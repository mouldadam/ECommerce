using Microsoft.EntityFrameworkCore;
using ECommerceAPI.Models;

namespace ECommerceAPI.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Product> Products { get; set; } = null!;
    public DbSet<Order> Orders { get; set; } = null!;
    public DbSet<OrderItem> OrderItems { get; set; } = null!;
    public DbSet<Cart> Carts { get; set; } = null!;
    public DbSet<CartItem> CartItems { get; set; } = null!;

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.Entity<Product>().HasData(
            new Product { Id = 1, Name = "Sample Product 1", Description = "A sample product", Price = 9.99m, ImageUrl = null },
            new Product { Id = 2, Name = "Sample Product 2", Description = "Another sample product", Price = 19.99m, ImageUrl = null },
            new Product { Id = 3, Name = "Coffee Mug", Description = "Ceramic mug", Price = 7.50m, ImageUrl = null },
            new Product { Id = 4, Name = "Notebook", Description = "A5 notebook", Price = 4.25m, ImageUrl = null }
        );

        modelBuilder.Entity<Order>(eb =>
        {
            eb.HasMany(o => o.Items).WithOne(i => i.Order!).HasForeignKey(i => i.OrderId);
        });

        modelBuilder.Entity<Cart>(eb =>
        {
            eb.HasMany(c => c.Items).WithOne(i => i.Cart!).HasForeignKey(i => i.CartId);
            eb.HasKey(c => c.Id);
        });
        // Seed a sample order and items
        modelBuilder.Entity<Order>().HasData(new Order { Id = 1, CustomerId = "guest", CreatedAt = DateTime.UtcNow, Total = 29.98m });
        modelBuilder.Entity<OrderItem>().HasData(
            new OrderItem { Id = 1, OrderId = 1, ProductId = 1, Quantity = 2, UnitPrice = 9.99m }
        );

        // Seed a sample cart
        modelBuilder.Entity<Cart>().HasData(new Cart { Id = "cart-guest", CustomerId = "guest" });
        modelBuilder.Entity<CartItem>().HasData(new CartItem { Id = 1, CartId = "cart-guest", ProductId = 2, Quantity = 1 });
    }
}
