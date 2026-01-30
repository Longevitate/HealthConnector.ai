#!/bin/bash

# HealthConnector.ai Development Startup Script
# Bash script for Mac/Linux

echo "🚀 Starting HealthConnector.ai Development Environment"
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "⚠️  No .env file found. Creating from template..."
    cp .env.example .env
    echo "✅ Created .env file. Please review and update if needed."
    echo ""
fi

# Check if Docker is running
echo "🔍 Checking Docker..."
if ! docker version > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi
echo "✅ Docker is running"

echo ""
echo "🐳 Starting Docker containers..."
docker-compose up -d

echo ""
echo "⏳ Waiting for services to be ready..."
sleep 5

echo ""
echo "✨ Services started successfully!"
echo ""
echo "📍 Your services are running at:"
echo "   🌐 Marketing Website: http://localhost:3000"
echo "   📝 Strapi CMS Admin: http://localhost:1337/admin"
echo "   🗄️  PostgreSQL:       localhost:5432"
echo ""
echo "📖 Next Steps:"
echo "   1. Open http://localhost:3000 to see the landing page"
echo "   2. Open http://localhost:1337/admin to create your Strapi admin account"
echo "   3. Read GETTING_STARTED.md for detailed setup instructions"
echo ""
echo "💡 Useful Commands:"
echo "   View logs:  docker-compose logs -f"
echo "   Stop:       docker-compose down"
echo "   Restart:    docker-compose restart"
echo ""
echo "🎉 Happy coding!"
echo ""

# Ask if user wants to open browser
read -p "Would you like to open the website in your browser? (Y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]] || [[ -z $REPLY ]]; then
    # Detect OS and open browser accordingly
    if [[ "$OSTYPE" == "darwin"* ]]; then
        open http://localhost:3000
        sleep 2
        open http://localhost:1337/admin
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        xdg-open http://localhost:3000
        sleep 2
        xdg-open http://localhost:1337/admin
    fi
fi

