namespace ECommerceAPI.Models;

public class Cart
{
    public string Id { get; set; } = Guid.NewGuid().ToString();
    public string? CustomerId { get; set; }
    public List<CartItem> Items { get; set; } = new();
}
