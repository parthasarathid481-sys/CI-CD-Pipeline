using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

var builder = WebApplication.CreateBuilder(args);

// ✅ Register controllers (so ASP.NET can find HealthController)
builder.Services.AddControllers();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseDeveloperExceptionPage();
}

// ✅ Optional test root route
app.MapGet("/", () => "SampleApi is running ✅");

// ✅ This is the critical line that maps [ApiController] + [Route] endpoints
app.MapControllers();

app.Run();
