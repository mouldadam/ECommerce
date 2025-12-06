using AutoMapper;
using Microsoft.EntityFrameworkCore;
using ECommerceAPI.Data;
using ECommerceAPI.DTOs;
using ECommerceAPI.Models;

namespace ECommerceAPI.Services;

public class OrdersService
{
    private readonly AppDbContext _db;
    private readonly IMapper _mapper;

    public OrdersService(AppDbContext db, IMapper mapper)
    {
        _db = db;
        _mapper = mapper;
    }

    public async Task<OrderDto> CreateOrderAsync(OrderDto dto)
    {
        var order = _mapper.Map<Order>(dto);
        order.CreatedAt = DateTime.UtcNow;
        _db.Orders.Add(order);
        await _db.SaveChangesAsync();
        return _mapper.Map<OrderDto>(order);
    }

    public async Task<IEnumerable<OrderDto>> GetAllAsync()
    {
        var orders = await _db.Orders.Include(o => o.Items).ToListAsync();
        return _mapper.Map<IEnumerable<OrderDto>>(orders);
    }
}
