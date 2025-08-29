var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => "Hello from SampleApi!");
app.MapGet("/health", () => "OK");

app.Run();


