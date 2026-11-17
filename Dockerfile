# Stage 1: Base image
FROM mcr.microsoft.com/dotnet/aspnet:7.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

# Stage 2: Build the application
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /src
COPY aspnetapp.sln .
COPY . .
RUN dotnet restore "aspnetapp.sln"
RUN dotnet build "aspnetapp.sln" -c Release -o /app/src

# Publish the application
FROM build AS publish
WORKDIR /publish
RUN dotnet publish "aspnetapp.sln" -c Release -o /app/publish

# Stage 3: Final image
FROM base AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "aspnetapp.dll"]
