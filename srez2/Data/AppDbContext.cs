using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace srez2.Data;

public partial class AppDbContext : DbContext
{
    public AppDbContext()
    {
    }

    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<CategoryInvent> CategoryInvents { get; set; }

    public virtual DbSet<Inventory> Inventories { get; set; }

    public virtual DbSet<Sostoyani> Sostoyanis { get; set; }

    public virtual DbSet<Status> Statuses { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host=localhost;Port=5432;Database=Srez2;Username=postgres;Password=1234");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<CategoryInvent>(entity =>
        {
            entity.HasKey(e => e.CategoryId).HasName("Category_invent_pkey");

            entity.ToTable("Category_invent");

            entity.Property(e => e.CategoryId).HasColumnName("category_id");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        modelBuilder.Entity<Inventory>(entity =>
        {
            entity.HasKey(e => e.InventoryId).HasName("inventory_pkey");

            entity.ToTable("inventory");

            entity.Property(e => e.InventoryId).HasColumnName("inventory_id");
            entity.Property(e => e.CategoryId).HasColumnName("category_id");
            entity.Property(e => e.Cost).HasColumnName("cost");
            entity.Property(e => e.Description).HasColumnName("description");
            entity.Property(e => e.Name).HasColumnName("name");
            entity.Property(e => e.Pages).HasColumnName("pages");
            entity.Property(e => e.SostoyaniId).HasColumnName("sostoyani_id");
            entity.Property(e => e.StatusId).HasColumnName("status_id");

            entity.HasOne(d => d.Category).WithMany(p => p.Inventories)
                .HasForeignKey(d => d.CategoryId)
                .HasConstraintName("qqq");

            entity.HasOne(d => d.Sostoyani).WithMany(p => p.Inventories)
                .HasForeignKey(d => d.SostoyaniId)
                .HasConstraintName("www");

            entity.HasOne(d => d.Status).WithMany(p => p.Inventories)
                .HasForeignKey(d => d.StatusId)
                .HasConstraintName("eee");
        });

        modelBuilder.Entity<Sostoyani>(entity =>
        {
            entity.HasKey(e => e.IdSost).HasName("Sostoyani_pkey");

            entity.ToTable("Sostoyani");

            entity.Property(e => e.IdSost).HasColumnName("id_sost");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        modelBuilder.Entity<Status>(entity =>
        {
            entity.HasKey(e => e.StatusId).HasName("Status_pkey");

            entity.ToTable("Status");

            entity.Property(e => e.StatusId).HasColumnName("status_id");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
