# Stage 1: Build aplikasi menggunakan .NET 8 SDK
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY ["BlazorDeployDemo.csproj", "./"]
RUN dotnet restore "BlazorDeployDemo.csproj"

COPY . .
RUN dotnet publish "BlazorDeployDemo.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 2: Runtime image yang ringan untuk produksi
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Render dan platform cloud umumnya membaca port 8080 atau variabel PORT
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "BlazorDeployDemo.dll"]
