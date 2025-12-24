using System;
using System.Collections.Generic;

namespace srez2.Data;

public partial class Status
{
    public int StatusId { get; set; }

    public string? Name { get; set; }

    public virtual ICollection<Inventory> Inventories { get; set; } = new List<Inventory>();
}
