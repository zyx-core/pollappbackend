# Stage 1: Build and Publish
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["FifaPollApi.csproj", "./"]
RUN dotnet restore "FifaPollApi.csproj"
COPY . .
RUN dotnet build "FifaPollApi.csproj" -c Release -o /app/build
RUN dotnet publish "FifaPollApi.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Stage 2: Serve the application
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080
ENV ASPNETCORE_URLS=http://+:8080
ENTRYPOINT ["dotnet", "FifaPollApi.dll"]
