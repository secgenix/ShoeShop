using Npgsql;
using System.IO;

namespace ShoeShop;

public record Customer(int Id, string Name, string Role)
{
    public bool Admin => Role == "Администратор";
    public bool Staff => Admin || Role == "Менеджер";
}
public record Variant(int Id, decimal Size, int Stock)
{
    public override string ToString() => $"{Size:0.#}   ·   {Stock} шт.";
}
public record Product(int Id, string Name, string Category, string Maker, string Material,
    string Description, string Photo, decimal Price, bool Discount, List<Variant> Sizes)
{
    public int Stock => Sizes.Sum(v => v.Stock);
    public bool Low => Stock <= 3;
    public string Availability => $"В наличии: {(Stock > 5 ? "много" : "мало")} ({Stock})";
    public string Cost => $"{Price:N2} ₽";
    public string ImagePath => "pack://application:,,,/Images/" + Photo;
}
public record Line(int Id, string Name, string Maker, decimal Size, decimal Price, int Quantity)
{
    public decimal Total => Quantity * Price;
}
public record Order(int Id, DateTime Date, string Client);

public static class Database
{
    static NpgsqlConnection Open()
    {
        var config = Environment.GetEnvironmentVariable("SHOESHOP_DB");
        var folder = new DirectoryInfo(AppContext.BaseDirectory);
        while (folder != null && string.IsNullOrWhiteSpace(config))
        {
            var path = Path.Combine(folder.FullName, "database.local");
            if (File.Exists(path))
                config = File.ReadAllText(path).Trim();
            folder = folder.Parent;
        }
        if (string.IsNullOrWhiteSpace(config))
            throw new InvalidOperationException("Укажите строку подключения в database.local рядом с приложением.");
        var conn = new NpgsqlConnection(config);
        conn.Open();
        return conn;
    }

    static List<T> Read<T>(string sql, Func<NpgsqlDataReader, T> map, params object[] args)
    {
        using var conn = Open();
        using var cmd = new NpgsqlCommand(sql, conn);
        foreach (var value in args)
            cmd.Parameters.Add(new NpgsqlParameter { Value = value });
        using var reader = cmd.ExecuteReader();
        var rows = new List<T>();
        while (reader.Read())
            rows.Add(map(reader));
        return rows;
    }

    public static Customer? Login(string login) => Read("""
        SELECT u.id, concat_ws(' ', last_name, first_name, middle_name), r.name
        FROM users u JOIN roles r ON r.id=u.role_id WHERE login=$1
        """, r => new Customer(r.GetInt32(0), r.GetString(1), r.GetString(2)), login).SingleOrDefault();

    public static List<string> Categories() =>
        Read("SELECT name FROM categories ORDER BY name", r => r.GetString(0));

    public static List<Product> Catalog()
    {
        var sizes = Read("""
            SELECT product_id, s.id, z.size, stock FROM stock_items s
            JOIN sizes z ON z.id=s.size_id ORDER BY z.size
            """, r => (Product: r.GetInt32(0), Item: new Variant(r.GetInt32(1), r.GetDecimal(2), r.GetInt32(3))))
            .ToLookup(x => x.Product, x => x.Item);

        return Read("""
            SELECT p.id,p.name,c.name,m.name,coalesce(composition,''),coalesce(description,''),
                   coalesce(image,''),price, NOT EXISTS (
                     SELECT 1 FROM stock_items s JOIN order_items i ON i.stock_item_id=s.id
                     JOIN orders o ON o.id=i.order_id WHERE s.product_id=p.id
                     AND o.order_date >= date_trunc('month',current_date)-interval '1 month'
                     AND o.order_date < date_trunc('month',current_date))
            FROM products p JOIN manufacturers m ON m.id=p.manufacturer_id
            JOIN subcategories b ON b.id=p.subcategory_id
            JOIN categories c ON c.id=b.category_id ORDER BY p.id
            """, r =>
        {
            int id = r.GetInt32(0);
            bool discount = r.GetBoolean(8);
            decimal price = decimal.Round(r.GetDecimal(7) * (discount ? 0.75m : 1m), 2, MidpointRounding.AwayFromZero);
            var file = Path.GetFileName(r.GetString(6));
            if (!file.StartsWith("IMG_") || !Images.Contains(file))
                file = "picture.png";
            return new Product(id, r.GetString(1), r.GetString(2), r.GetString(3), r.GetString(4),
                r.GetString(5), file, price, discount, sizes[id].ToList());
        });
    }

    static readonly HashSet<string> Images = LoadImages();
    static HashSet<string> LoadImages()
    {
        var assembly = typeof(Database).Assembly;
        using var stream = assembly.GetManifestResourceStream("ShoeShop.g.resources")!;
        using var resources = new System.Resources.ResourceReader(stream);
        var names = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var it = resources.GetEnumerator();
        while (it.MoveNext())
            names.Add(Path.GetFileName((string)it.Key));
        return names;
    }

    public static List<Order> Orders() => Read("""
        SELECT o.id,order_date,concat_ws(' ',last_name,first_name,middle_name)
        FROM orders o JOIN users u ON u.id=o.user_id ORDER BY order_date DESC,o.id DESC
        """, r => new Order(r.GetInt32(0), r.GetDateTime(1), r.GetString(2)));

    public static List<Line> Lines(int order) => Read("""
        SELECT s.id,p.name,m.name,z.size,i.price,i.quantity FROM order_items i
        JOIN stock_items s ON s.id=i.stock_item_id JOIN sizes z ON z.id=s.size_id
        JOIN products p ON p.id=s.product_id JOIN manufacturers m ON m.id=p.manufacturer_id
        WHERE i.order_id=$1 ORDER BY s.id
        """, r => new Line(r.GetInt32(0), r.GetString(1), r.GetString(2), r.GetDecimal(3),
            r.GetDecimal(4), r.GetInt32(5)), order);

    public static int Save(Customer user, List<Line> lines, Order? original = null,
        List<Line>? before = null, DateTime? date = null)
    {
        bool deleting = original != null && date == null;
        if (original != null && !(deleting ? user.Staff : user.Admin))
            throw new InvalidOperationException("Недостаточно прав.");
        if (!deleting && lines.Count == 0)
            throw new InvalidOperationException("Добавьте товар в заказ.");
        using var conn = Open();
        using var tx = conn.BeginTransaction();
        object? Run(string sql, params object[] values)
        {
            using var cmd = new NpgsqlCommand(sql, conn, tx);
            foreach (var value in values)
                cmd.Parameters.Add(new NpgsqlParameter { Value = value });
            return cmd.ExecuteScalar();
        }
        int id;
        if (original == null)
            id = (int)Run("INSERT INTO orders(user_id,order_date) VALUES($1,current_date) RETURNING id", user.Id)!;
        else
        {
            id = original.Id;
            // Проверяем, что другой сотрудник не изменил заказ после открытия.
            if (Run("SELECT order_date FROM orders WHERE id=$1 FOR UPDATE", id) is not DateTime old ||
                old != original.Date || !Lines(id).SequenceEqual(before!))
                throw new InvalidOperationException("Заказ уже изменён. Откройте список заново.");
            Run("""
                UPDATE stock_items s SET stock=stock+i.quantity FROM order_items i
                WHERE s.id=i.stock_item_id AND i.order_id=$1
                """, id);
            Run("DELETE FROM order_items WHERE order_id=$1", id);
            if (deleting)
                Run("DELETE FROM orders WHERE id=$1", id);
            else
                Run("UPDATE orders SET order_date=$1::date WHERE id=$2", DateOnly.FromDateTime(date!.Value), id);
        }
        foreach (var line in lines.OrderBy(l => l.Id))
        {
            if (line.Quantity < 1 || Run("""
                UPDATE stock_items SET stock=stock-$1 WHERE id=$2 AND stock >= $1 RETURNING id
                """, line.Quantity, line.Id) == null)
                throw new InvalidOperationException($"Недостаточно пар «{line.Name}», размер {line.Size:0.#}. Обновите каталог.");
            Run("""
                INSERT INTO order_items(order_id,stock_item_id,quantity,price) VALUES($1,$2,$3,$4)
                """, id, line.Id, line.Quantity, line.Price);
        }
        tx.Commit();
        return id;
    }
}
