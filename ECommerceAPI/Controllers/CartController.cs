using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ECommerceAPI.Data;
using ECommerceAPI.Models;

namespace ECommerceAPI.Controllers;

[ApiController]
[Route("api/[controller]")]
public class CartController : ControllerBase
{
    private readonly AppDbContext _db;

    public CartController(AppDbContext db)
    {
        _db = db;
    }

    [HttpGet("{id}")]
    public async Task<ActionResult<Cart>> Get(string id)
    {
        var cart = await _db.Carts.Include(c => c.Items).FirstOrDefaultAsync(c => c.Id == id);
        if (cart == null) return NotFound();
        return cart;
    }

    [HttpPost]
    public async Task<ActionResult<Cart>> Create(Cart cart)
    {
        _db.Carts.Add(cart);
        await _db.SaveChangesAsync();
        return CreatedAtAction(nameof(Get), new { id = cart.Id }, cart);
    }

    [HttpPost("{id}/items")]
    public async Task<IActionResult> AddItem(string id, CartItem item)
    {
        var cart = await _db.Carts.Include(c => c.Items).FirstOrDefaultAsync(c => c.Id == id);
        if (cart == null) return NotFound();
        item.CartId = cart.Id;
        cart.Items.Add(item);
        await _db.SaveChangesAsync();
        return NoContent();
    }
}
