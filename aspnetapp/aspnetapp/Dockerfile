# Stage 1: Base image
FROM mcr.microsoft.com/dotnet/aspnet:7.0 AS base
ARG ENV_VAR
ENV ASPNETCORE_ENVIRONMENT=$ENV_VAR
WORKDIR /app
EXPOSE 80
EXPOSE 443

# Stage 2: Build the application
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /src
COPY . .
RUN dotnet restore "aspnetapp.csproj"
RUN dotnet build "aspnetapp.csproj" -c Release -o /src/build

# Stage 3: Publish the application
FROM build AS publish
RUN dotnet publish "aspnetapp.csproj" -c Release -o /app/publish

# Stage 4: Final image
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "aspnetapp.dll"]