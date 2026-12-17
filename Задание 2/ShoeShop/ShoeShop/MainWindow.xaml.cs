using System.Windows;

namespace ShoeShop;

public partial class MainWindow : Window
{
    public MainWindow() => InitializeComponent();

    private void LoginButton_Click(object sender, RoutedEventArgs e)
    {
        ShopWindow.Guard(() =>
        {
            var login = LoginTextBox.Text.Trim();
            if (login.Length == 0)
                throw new InvalidOperationException("Введите логин.");
            EnterShop(Database.Login(login) ?? throw new InvalidOperationException("Логин не найден. Проверьте написание."));
        });
    }

    private void Guest_Click(object sender, RoutedEventArgs e) => ShopWindow.Guard(() => EnterShop(null));

    void EnterShop(Customer? user)
    {
        var shop = new ShopWindow(user);
        Hide();
        try { shop.ShowDialog(); }
        finally
        {
            LoginTextBox.Clear();
            Show();
            LoginTextBox.Focus();
        }
    }
}
