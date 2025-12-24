using System;
using System.Collections.Generic;

namespace srez2.Data;

public partial class CategoryInvent
{
    public int CategoryId { get; set; }

    public string? Name { get; set; }

    public virtual ICollection<Inventory> Inventories { get; set; } = new List<Inventory>();
}
