using System.Net.Http.Json;
using Xunit;
using Microsoft.AspNetCore.Mvc.Testing;
using ECommerceAPI;
using ECommerceAPI.DTOs;

public class ProductsIntegrationTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly WebApplicationFactory<Program> _factory;

    public ProductsIntegrationTests(WebApplicationFactory<Program> factory)
    {
        _factory = factory;
    }

    [Fact]
    public async Task Get_Returns_Product_List()
    {
        var client = _factory.CreateClient();
        var products = await client.GetFromJsonAsync<ProductDto[]>("/api/products");
        Assert.NotNull(products);
        Assert.NotEmpty(products);
    }
}
