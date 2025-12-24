using System;
using System.Collections.Generic;

namespace srez2.Data;

public partial class Inventory
{
    public int InventoryId { get; set; }

    public string? Name { get; set; }

    public int? CategoryId { get; set; }

    public int? SostoyaniId { get; set; }

    public decimal? Cost { get; set; }

    public string? Pages { get; set; }

    public string? Description { get; set; }

    public int? StatusId { get; set; }

    public virtual CategoryInvent? Category { get; set; }

    public virtual Sostoyani? Sostoyani { get; set; }

    public virtual Status? Status { get; set; }
}
