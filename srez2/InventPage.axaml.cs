using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Markup.Xaml;
using srez2.Data;
using Microsoft.EntityFrameworkCore;
using System.Linq;

namespace srez2;

public partial class InventPage : UserControl
{
    public InventPage()
    {
        InitializeComponent();
        LoadInventory();
    }
    private void LoadInventory()
    {
        var inventotyes = App.dbContext.Inventories
            .Include(p => p.Sostoyani).
            Include(p => p.Status).
            ToList();
        InventDataGrid.ItemsSource = inventotyes;
    }

    private async void AddButton_Click(object? sender, RoutedEventArgs e)
    {
        var addEditWindow = new AddEditInventWindow(new Inventory());
        await addEditWindow.ShowDialog(this.VisualRoot as Window);
        LoadInventory();
    }

    private async void EditButton_Click(object? sender, RoutedEventArgs e)
    {
        if ((sender as Button)?.Tag is Inventory selectedInvent)
        {
            var changeWindow = new AddEditInventWindow(selectedInvent);
            await changeWindow.ShowDialog(this.VisualRoot as Window);

        }
    }
}
