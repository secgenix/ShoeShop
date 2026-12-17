using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Data;

namespace ShoeShop;

public partial class ShopWindow : Window
{
    readonly Customer? user;
    List<Product> products = [];
    readonly List<Line> cart = [];

    public ShopWindow(Customer? customer)
    {
        InitializeComponent();
        user = customer;
        Person.Text = user?.Name ?? "Гость";
        Role.Text = user?.Role ?? "Просмотр каталога";
        if (user == null)
            Filters.Visibility = Basket.Visibility = Visibility.Collapsed;
        if (user?.Staff != true)
            History.Visibility = Visibility.Collapsed;
        Category.ItemsSource = Database.Categories().Prepend("Все категории").ToList();
        Category.SelectedIndex = Sort.SelectedIndex = 0;
        Reload();
    }

    public static void Guard(Action action)
    {
        try { action(); }
        catch (Exception ex)
        {
            string message = ex is InvalidOperationException ? ex.Message :
                "Не удалось выполнить операцию. Проверьте подключение к PostgreSQL и обновите данные.\n" + ex.Message;
            MessageBox.Show(message, "Чудо Обувь — Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    bool Confirm(string text) => MessageBox.Show(text, "Подтверждение", MessageBoxButton.YesNo,
        MessageBoxImage.Warning, MessageBoxResult.No) == MessageBoxResult.Yes;

    void Logout(object sender, RoutedEventArgs e) => Close();
    protected override void OnClosing(System.ComponentModel.CancelEventArgs e)
    {
        if (cart.Count > 0 && !Confirm("Выйти и очистить корзину?"))
            e.Cancel = true;
        base.OnClosing(e);
    }

    void RefreshClick(object sender, RoutedEventArgs e) => Guard(Reload);
    void Reload()
    {
        products = Database.Catalog();
        ApplyFilters();
    }

    void Filter(object sender, RoutedEventArgs e)
    {
        if (Catalog != null)
            ApplyFilters();
    }

    void ApplyFilters()
    {
        var term = Search.Text.Trim();
        var rows = products.Where(p => (Category.SelectedIndex <= 0 || p.Category == (string)Category.SelectedItem)
            && (p.Name.Contains(term, StringComparison.OrdinalIgnoreCase) ||
                p.Description.Contains(term, StringComparison.OrdinalIgnoreCase)));
        Catalog.ItemsSource = Sort.SelectedIndex switch
        {
            1 => rows.OrderBy(p => p.Price),
            2 => rows.OrderByDescending(p => p.Price),
            _ => rows
        };
        Count.Text = rows.Any() ? $"Каталог  ·  {rows.Count()} из {products.Count}" : "Товары не найдены";
        Basket.Content = $"Корзина  ·  {cart.Sum(l => (long)l.Quantity)}";
    }

    Window Dialog(string title, Panel panel, double width = 610)
    {
        var body = new DockPanel { Margin = new Thickness(20) };
        var header = new DockPanel();
        var window = new Window
        {
            Title = "Чудо Обувь — " + title,
            Owner = this,
            Icon = Icon,
            FontFamily = FontFamily,
            FontSize = 16,
            Foreground = Foreground,
            Width = width,
            Height = Math.Min(670, SystemParameters.WorkArea.Height - 20),
            MinWidth = 460,
            MinHeight = 350,
            WindowStartupLocation = WindowStartupLocation.CenterOwner,
            Content = body
        };
        var back = Btn("Назад", window.Close);
        DockPanel.SetDock(back, Dock.Right);
        header.Children.Add(back);
        header.Children.Add(Text(title, 23));
        DockPanel.SetDock(header, Dock.Top);
        body.Children.Add(header);
        body.Children.Add(new ScrollViewer { Content = panel, VerticalScrollBarVisibility = ScrollBarVisibility.Auto });
        return window;
    }

    static TextBlock Text(string text, int size = 16) => new()
    {
        Text = text,
        FontSize = size,
        TextWrapping = TextWrapping.Wrap,
        Margin = new Thickness(4, 6, 4, 6),
        FontWeight = size > 16 ? FontWeights.Bold : FontWeights.Normal
    };

    static Button Btn(string caption, Action action, bool primary = false)
    {
        var button = new Button { Content = caption };
        if (primary)
            button.Background = new SolidColorBrush(Color.FromRgb(112, 178, 175));
        button.Click += (_, _) => Guard(action);
        return button;
    }

    void Details(object sender, RoutedEventArgs e) => Guard(() =>
    {
        var p = (Product)((Button)sender).DataContext;
        var panel = new StackPanel();
        var win = Dialog("Карточка товара", panel);
        var items = panel.Children;
        items.Add(new Image { Source = new BitmapImage(new Uri(p.ImagePath)), Height = 174 });
        items.Add(Text(p.Name, 21));
        items.Add(Text($"{p.Category}  ·  {p.Maker}"));
        items.Add(Text(p.Cost + (p.Discount ? "   −25 %" : ""), 20));
        items.Add(Text(p.Description));
        items.Add(Text(p.Material));
        items.Add(Text("Размерный ряд модели: " + string.Join(", ", p.Sizes.Select(v => v.Size.ToString("0.#")))));
        var available = p.Sizes.Select(v => v with { Stock = v.Stock - (cart.Find(l => l.Id == v.Id)?.Quantity ?? 0) })
            .Where(v => v.Stock > 0).ToList();
        items.Add(Text(available.Count > 0 ? "Доступные размеры" : "Нет свободных пар"));
        if (available.Count > 0)
        {
            var size = new ComboBox { ItemsSource = available, SelectedIndex = 0, Padding = new Thickness(6) };
            items.Add(size);
            if (user != null)
            {
                var qty = new TextBox { Text = "1", Padding = new Thickness(6), MaxLength = 9 };
                qty.PreviewTextInput += (_, a) => a.Handled = !a.Text.All(char.IsAsciiDigit);
                items.Add(Text("Количество пар"));
                items.Add(qty);
                items.Add(Btn("Добавить в корзину", () =>
                {
                    var v = (Variant)size.SelectedItem;
                    if (!int.TryParse(qty.Text, out int n) || n < 1 || n > v.Stock)
                        throw new InvalidOperationException($"Введите целое число от 1 до {v.Stock}.");
                    var old = cart.Find(l => l.Id == v.Id);
                    if (old != null)
                        cart.Remove(old);
                    cart.Add(new Line(v.Id, p.Name, p.Maker, v.Size, p.Price, n + (old?.Quantity ?? 0)));
                    ApplyFilters();
                    win.Close();
                }, true));
            }
        }
        win.ShowDialog();
    });

    void CartClick(object sender, RoutedEventArgs e) => Guard(() => ShowLines(null));

    void ShowLines(Order? order)
    {
        if (user == null || (order != null && !user.Staff))
            return;
        var before = order == null ? new List<Line>() : Database.Lines(order.Id);
        var lines = order == null ? cart : before.ToList();
        var panel = new StackPanel();
        var win = Dialog(order == null ? "Корзина" : $"Заказ № {order.Id}", panel, 790);
        var date = new DatePicker { SelectedDate = order?.Date, IsEnabled = user.Admin, Margin = new Thickness(4) };
        void Draw()
        {
            var items = panel.Children;
            items.Clear();
            items.Add(Text(order?.Client ?? user.Name, 18));
            if (order != null)
                items.Add(date);
            foreach (var line in lines)
            {
                var block = new StackPanel { Background = new SolidColorBrush(Color.FromRgb(237, 249, 245)), Margin = new Thickness(4) };
                block.Children.Add(Text($"{line.Name}  ·  {line.Maker}", 18));
                var row = new WrapPanel();
                row.Children.Add(Text($"Размер {line.Size:0.#}    {line.Price:N2} ₽ × {line.Quantity} = {line.Total:N2} ₽"));
                void Change(int delta)
                {
                    var count = line.Quantity + delta;
                    int max = products.SelectMany(p => p.Sizes).First(v => v.Id == line.Id).Stock;
                    if (delta > 0 && count > max)
                        throw new InvalidOperationException("Больше пар этого размера нет.");
                    if (count > 0)
                        lines[lines.IndexOf(line)] = line with { Quantity = count };
                    else
                        lines.Remove(line);
                    Draw();
                }
                if (order == null)
                {
                    row.Children.Add(Btn("−", () => Change(-1)));
                    row.Children.Add(Btn("+", () => Change(1)));
                }
                if (order == null || user.Admin)
                    row.Children.Add(Btn("Убрать", () =>
                    {
                        lines.Remove(line);
                        Draw();
                    }));
                block.Children.Add(row);
                items.Add(block);
            }
            items.Add(Text(lines.Count == 0 ? "Нет позиций" : $"Итого   {lines.Sum(l => l.Total):N2} ₽", 22));
            if (order == null)
            {
                ApplyFilters();
                items.Add(Btn("Продолжить выбор", win.Close));
                if (lines.Count == 0)
                    return;
                items.Add(Btn("Подтвердить заказ", () =>
                {
                    if (!Confirm($"Оформить заказ на {lines.Sum(l => l.Total):N2} ₽?"))
                        return;
                    int id = Database.Save(user, lines);
                    cart.Clear();
                    win.Close();
                    MessageBox.Show($"Заказ № {id} оформлен.", "Чудо Обувь", MessageBoxButton.OK, MessageBoxImage.Information);
                }, true));
                items.Add(Btn("Очистить корзину", () =>
                {
                    if (Confirm("Удалить все позиции из корзины?"))
                    {
                        cart.Clear();
                        Draw();
                    }
                }));
            }
            else
            {
                if (user.Admin)
                    items.Add(Btn("Сохранить изменения", () =>
                    {
                        if (date.SelectedDate == null || lines.Count == 0)
                            throw new InvalidOperationException("Выберите дату и оставьте хотя бы одну позицию.");
                        if (!Confirm("Сохранить изменения заказа?"))
                            return;
                        Database.Save(user, lines, order, before, date.SelectedDate);
                        win.Close();
                    }, true));
                items.Add(Btn("Удалить заказ", () =>
                {
                    if (!Confirm($"Удалить заказ № {order.Id} и вернуть пары на склад?"))
                        return;
                    Database.Save(user, [], order, before);
                    win.Close();
                }));
            }
        }
        Draw();
        win.ShowDialog();
        Reload();
    }

    void OrdersClick(object sender, RoutedEventArgs e) => Guard(() =>
    {
        if (user?.Staff != true)
            return;
        var panel = new StackPanel();
        var win = Dialog("Заказы", panel, 730);
        void Draw()
        {
            panel.Children.Clear();
            panel.Children.Add(Btn("Новый заказ из каталога", () =>
            {
                win.Close();
                Search.Clear();
                Category.SelectedIndex = 0;
                Search.Focus();
            }, true));
            foreach (var order in Database.Orders())
            {
                var btn = Btn($"№ {order.Id}     {order.Date:dd.MM.yyyy}     {order.Client}", () =>
                {
                    ShowLines(order);
                    Draw();
                });
                btn.HorizontalContentAlignment = HorizontalAlignment.Left;
                panel.Children.Add(btn);
            }
        }
        Draw();
        win.ShowDialog();
    });
}
