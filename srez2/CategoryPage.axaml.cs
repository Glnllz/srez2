using Avalonia;
using Avalonia.Controls;
using Avalonia.Markup.Xaml;
using Microsoft.EntityFrameworkCore;
using srez2.Data;
using Microsoft.EntityFrameworkCore;
using System.Linq;

namespace srez2;

public partial class CategoryPage : UserControl
{
    public CategoryPage()
    {
        InitializeComponent();
        LoadCategory();
    }
    private void LoadCategory()
    {
        var categoryes = App.dbContext.CategoryInvents.ToList();
        CategoryDataGrid.ItemsSource = categoryes;
    }
}