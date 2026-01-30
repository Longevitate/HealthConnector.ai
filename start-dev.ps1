# HealthConnector.ai Development Startup Script
# PowerShell script for Windows

Write-Host "🚀 Starting HealthConnector.ai Development Environment" -ForegroundColor Cyan
Write-Host ""

# Check if .env exists
if (-not (Test-Path ".env")) {
    Write-Host "⚠️  No .env file found. Creating from template..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "✅ Created .env file. Please review and update if needed." -ForegroundColor Green
    Write-Host ""
}

# Check if Docker is running
Write-Host "🔍 Checking Docker..." -ForegroundColor Cyan
try {
    docker version | Out-Null
    Write-Host "✅ Docker is running" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker is not running. Please start Docker Desktop first." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "🐳 Starting Docker containers..." -ForegroundColor Cyan
docker-compose up -d

Write-Host ""
Write-Host "⏳ Waiting for services to be ready..." -ForegroundColor Cyan
Start-Sleep -Seconds 5

Write-Host ""
Write-Host "✨ Services started successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📍 Your services are running at:" -ForegroundColor Cyan
Write-Host "   🌐 Marketing Website: http://localhost:3000" -ForegroundColor White
Write-Host "   📝 Strapi CMS Admin: http://localhost:1337/admin" -ForegroundColor White
Write-Host "   🗄️  PostgreSQL:       localhost:5432" -ForegroundColor White
Write-Host ""
Write-Host "📖 Next Steps:" -ForegroundColor Cyan
Write-Host "   1. Open http://localhost:3000 to see the landing page" -ForegroundColor White
Write-Host "   2. Open http://localhost:1337/admin to create your Strapi admin account" -ForegroundColor White
Write-Host "   3. Read GETTING_STARTED.md for detailed setup instructions" -ForegroundColor White
Write-Host ""
Write-Host "💡 Useful Commands:" -ForegroundColor Cyan
Write-Host "   View logs:  docker-compose logs -f" -ForegroundColor White
Write-Host "   Stop:       docker-compose down" -ForegroundColor White
Write-Host "   Restart:    docker-compose restart" -ForegroundColor White
Write-Host ""
Write-Host "🎉 Happy coding!" -ForegroundColor Green
Write-Host ""

# Ask if user wants to open browser
$open = Read-Host "Would you like to open the website in your browser? (Y/n)"
if ($open -eq "" -or $open -eq "Y" -or $open -eq "y") {
    Start-Process "http://localhost:3000"
    Start-Sleep -Seconds 2
    Start-Process "http://localhost:1337/admin"
}

