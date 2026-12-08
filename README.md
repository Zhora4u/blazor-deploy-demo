# BlazorDeployDemo (.NET 8)

Proyek starter ASP.NET Core + Blazor Interactive Server yang siap di-deploy ke layanan cloud gratis (Render, Railway, atau Docker host).

## Struktur File
- `BlazorDeployDemo.csproj` : Definisi target framework (.NET 8).
- `Program.cs` : Konfigurasi server, routing Blazor, dan endpoint API (`/api/health`).
- `Dockerfile` : Instruksi multi-stage build agar server cloud dapat mengompilasi kode C# otomatis.
- `Components/` : Komponen UI Razor/Blazor (`Home.razor` dan `Counter.razor`).
- `wwwroot/app.css` : Styling tampilan web.

## Cara Deploy Gratis (Tanpa Install SDK di Komputer/HP)
1. Buat repositori baru di **GitHub**.
2. Ekstrak file ZIP ini, lalu upload seluruh isi foldernya ke repositori GitHub tersebut.
3. Buka **Render.com**, buat **Web Service** baru, lalu hubungkan ke repositori GitHub tadi.
4. Pilih **Language: Docker** dan paket **Free**, lalu klik **Deploy Web Service**.
