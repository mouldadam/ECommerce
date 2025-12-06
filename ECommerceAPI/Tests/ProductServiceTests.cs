using Xunit;
using Microsoft.EntityFrameworkCore;
using ECommerceAPI.Data;
using ECommerceAPI.Services;
using AutoMapper;
using ECommerceAPI.Mapping;
using ECommerceAPI.DTOs;

public class ProductServiceTests
{
    private readonly IMapper _mapper;

    public ProductServiceTests()
    {
        var config = new MapperConfiguration(cfg => cfg.AddProfile<MappingProfile>());
        _mapper = config.CreateMapper();
    }

    [Fact]
    public async Task CreateAndGetProduct()
    {
        var options = new DbContextOptionsBuilder<AppDbContext>().UseInMemoryDatabase("TestDb").Options;
        using var context = new AppDbContext(options);
        var service = new ProductService(context, _mapper);

        var dto = new ProductDto { Name = "Test", Price = 1.23m };
        var created = await service.CreateAsync(dto);
        var fetched = await service.GetByIdAsync(created.Id);

        Assert.NotNull(fetched);
        Assert.Equal("Test", fetched!.Name);
    }
}
