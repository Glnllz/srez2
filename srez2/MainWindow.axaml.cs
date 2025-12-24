using Avalonia.Controls;
using Avalonia.Interactivity;

namespace srez2
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void InventButton_Click(object? sender, RoutedEventArgs e)
        {
            MainContentControl.Content = new InventPage();
        }
        private void CategoryButton_Click(object? sender, RoutedEventArgs e)
        {
            MainContentControl.Content = new CategoryPage();
        }
    }
}