using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Markup.Xaml;
using System.Linq;
using srez2.Data;

namespace srez2
{

    public partial class AddEditInventWindow : Window
    {
        private Inventory _invent;
        public AddEditInventWindow()
        {
            InitializeComponent();
        }
        public AddEditInventWindow(Inventory invent)
        {
            InitializeComponent();
            _invent = invent;

            NameTextBox.Text = _invent.Name;
            PriceTextBox.Text = _invent.Cost?.ToString();
            LoadCategories();
            LoadSostoyani();
        }

        private void LoadCategories()
        {
            var categories = App.dbContext.CategoryInvents.ToList();
            CategoryComboBox.ItemsSource = categories;
            if (_invent?.CategoryId != null)
            {
                CategoryComboBox.SelectedItem = categories.FirstOrDefault(c => c.CategoryId == _invent.CategoryId);
            }
        }
        private void LoadSostoyani()
        {
            var sostoyanis = App.dbContext.Sostoyanis.ToList();
            SostoyaniComboBox.ItemsSource = sostoyanis;
            if (_invent?.SostoyaniId != null)
            {
                SostoyaniComboBox.SelectedItem = sostoyanis.FirstOrDefault(s => s.IdSost == _invent.SostoyaniId);
            }
        }

        private void SaveButton_Click(object? sender, RoutedEventArgs e)
        {
            _invent.Name = NameTextBox.Text;
            if (decimal.TryParse(PriceTextBox.Text, out var price))
            {
                _invent.Cost = price;
            }
            if (CategoryComboBox.SelectedItem is CategoryInvent selectedCategory)
            {
                _invent.CategoryId = selectedCategory.CategoryId;
            }
            if (SostoyaniComboBox.SelectedItem is Sostoyani selectedSostoyani)
            {
                _invent.SostoyaniId= selectedSostoyani.IdSost;
            }

            if (_invent.InventoryId == 0)
            {
                App.dbContext.Inventories.Add(_invent);
            }

            App.dbContext.SaveChanges();
            Close();
        }
    }
}