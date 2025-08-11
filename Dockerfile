# 1. Build aşaması
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /src

# Solution ve projeleri kopyala
COPY SmartPetProject.sln ./
COPY SmartPetProject.API/SmartPetProject.API.csproj SmartPetProject.API/
COPY SmartPetProject.BusinessLayer/SmartPetProject.BusinessLayer.csproj SmartPetProject.BusinessLayer/
COPY SmartPetProject.DataAccessLayer/SmartPetProject.DataAccessLayer.csproj SmartPetProject.DataAccessLayer/
COPY SmartPetProject.DtoLayer/SmartPetProject.DtoLayer.csproj SmartPetProject.DtoLayer/
COPY SmartPetProject.EntityLayer/SmartPetProject.EntityLayer.csproj SmartPetProject.EntityLayer/

# Restore yap
RUN dotnet restore SmartPetProject.sln

# Tüm dosyaları kopyala
COPY . ./

# Publish et
RUN dotnet publish SmartPetProject.API/SmartPetProject.API.csproj -c Release -o /app/publish

# 2. Runtime aşaması
FROM mcr.microsoft.com/dotnet/aspnet:7.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish ./

ENTRYPOINT ["dotnet", "SmartPetProject.API.dll"]
