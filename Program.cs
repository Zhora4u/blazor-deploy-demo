using BlazorDeployDemo.Components;

var builder = WebApplication.CreateBuilder(args);

// Tambahkan layanan Razor Components & Interactive Server
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    app.UseHsts();
}

app.UseStaticFiles();
app.UseAntiforgery();

app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

// Endpoint API sederhana untuk cek status server
app.MapGet("/api/health", () => Results.Ok(new
{
    Status = "Healthy",
    Framework = "ASP.NET Core 8 + Blazor",
    ServerTimeUtc = DateTime.UtcNow
}));

app.Run();
