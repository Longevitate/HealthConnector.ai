# Getting Started with HealthConnector.ai Platform

Welcome! This guide will help you get the marketing website and CMS running locally.

## 📋 Prerequisites

Before you begin, ensure you have:

- **Node.js 20+** - [Download](https://nodejs.org/)
- **Docker Desktop** - [Download](https://www.docker.com/products/docker-desktop/)
- **Git** - [Download](https://git-scm.com/)
- A code editor (VS Code recommended)

## 🚀 Quick Start (Docker)

The fastest way to get everything running:

### 1. Clone and Setup

```bash
# Clone the repository (if not already done)
cd W:\Dropbox\HealthConnector.ai

# Create environment file
copy .env.example .env
# Edit .env with your configuration if needed
```

### 2. Start All Services

```bash
# Start PostgreSQL, Strapi, and SvelteKit
npm run docker:up

# View logs (optional)
npm run docker:logs
```

This will start:
- ✅ **PostgreSQL** on `localhost:5432`
- ✅ **Strapi CMS** on `http://localhost:1337`
- ✅ **SvelteKit Website** on `http://localhost:3000`

### 3. Create Strapi Admin Account

1. Open http://localhost:1337/admin
2. Fill in the form to create your first admin user
3. You'll be redirected to the Strapi admin panel

### 4. View the Marketing Website

Open http://localhost:3000 in your browser to see the beautiful landing page!

## 🔧 Development Without Docker

If you prefer to run services individually:

### Install Dependencies

```bash
# Install root dependencies
npm install

# Install website dependencies
cd website
npm install

# Install CMS dependencies
cd ../cms
npm install
```

### Start PostgreSQL

Option 1: Use Docker just for PostgreSQL:
```bash
docker run -d \
  --name healthconnector-postgres \
  -e POSTGRES_USER=healthconnector \
  -e POSTGRES_PASSWORD=password123 \
  -e POSTGRES_DB=healthconnector_db \
  -p 5432:5432 \
  postgres:15-alpine

# Create additional databases
docker exec healthconnector-postgres psql -U healthconnector -d healthconnector_db -c "CREATE DATABASE healthconnector_strapi;"
```

Option 2: Install PostgreSQL natively on your system

### Start Strapi CMS

```bash
cd cms
npm run develop
```

Access at: http://localhost:1337/admin

### Start SvelteKit Website

```bash
cd website
npm run dev
```

Access at: http://localhost:3000

## 📁 Project Structure Explained

```
HealthConnector.ai/
├── website/                    # SvelteKit Frontend
│   ├── src/
│   │   ├── lib/               # Shared utilities and components
│   │   ├── routes/            # Pages and API routes
│   │   │   ├── +page.svelte           # Landing page
│   │   │   ├── pricing/               # Pricing page
│   │   │   ├── blog/                  # Blog (pulls from Strapi)
│   │   │   ├── auth/                  # Login/Signup
│   │   │   │   ├── login/
│   │   │   │   └── signup/
│   │   │   └── dashboard/             # Protected admin area
│   │   │       ├── +layout.svelte     # Dashboard shell
│   │   │       ├── +page.svelte       # Dashboard home
│   │   │       ├── epic/              # Epic credentials
│   │   │       ├── api-keys/          # API key management
│   │   │       ├── settings/          # Organization settings
│   │   │       └── billing/           # Subscription billing
│   │   ├── app.html           # HTML template
│   │   └── app.css            # Global styles
│   └── package.json
│
├── cms/                        # Strapi CMS
│   ├── config/                # Strapi configuration
│   ├── src/                   # Custom code and content types
│   └── package.json
│
├── docker/                     # Docker configuration
│   └── postgres/
│       └── init.sql           # Database initialization
│
├── docker-compose.yml          # Docker orchestration
├── package.json                # Monorepo root
├── .env.example                # Environment variables template
└── README.md                   # Main documentation
```

## 🎨 What's Been Built So Far

### ✅ Landing Page
- Modern, healthcare-focused design with gradient hero section
- Feature cards showcasing AI-powered search, Epic integration, real-time booking
- Stats section showing impact metrics
- "How It Works" section
- Professional footer with links
- Fully responsive (mobile, tablet, desktop)

### ✅ Marketing Pages
- **Pricing** - 4 tiers (Free Trial, Starter, Professional, Enterprise)
- **About** - Mission, problem/solution, company info
- **Documentation** - Guide links for Epic integration
- **Blog** - Article listing (ready to connect to Strapi)

### ✅ Authentication Pages
- **Login** - Email/password with "remember me" and forgot password
- **Signup** - Organization registration with validation
- Professional forms with icon inputs and error handling

### ✅ Dashboard (Protected Area)
- **Dashboard Home** - Usage stats, Epic status, quick actions, recent activity
- **Epic Integration** - Secure form to configure Epic FHIR credentials
  - Environment selector (Sandbox/Production)
  - Client ID input
  - Private key upload (.pem file)
  - Connection testing before saving
  - Security notices about encryption
- **Sidebar Navigation** - Easy access to all dashboard sections
- **Responsive Layout** - Mobile-friendly with hamburger menu

### ✅ Strapi CMS Setup
- PostgreSQL database connection
- Configuration files ready
- API endpoints structure
- Ready for content type creation

### ✅ Docker Setup
- Multi-container orchestration
- PostgreSQL with automatic database creation
- Hot-reload for development
- Network isolation
- Volume persistence

## 🛠️ Next Steps to Complete

### 1. Create Strapi Content Types

After starting Strapi, create these content types via the admin panel:

**Blog Post:**
1. Go to Content-Type Builder
2. Create new Collection Type: "blog-post"
3. Add fields:
   - `title` (Text, required)
   - `slug` (UID, attached to title)
   - `content` (Rich Text)
   - `excerpt` (Text)
   - `coverImage` (Media - Single)
   - `publishedAt` (DateTime)
4. Save and restart Strapi

**Category:**
- `name` (Text)
- `slug` (UID)
- `description` (Text)

**Testimonial:**
- `customerName` (Text)
- `organization` (Text)
- `role` (Text)
- `quote` (Text)
- `avatar` (Media - Single)
- `featured` (Boolean)

### 2. Implement Authentication Backend

Create API routes in `website/src/routes/api/`:

```typescript
// website/src/routes/api/auth/login/+server.ts
// website/src/routes/api/auth/signup/+server.ts
```

These should:
- Connect to PostgreSQL
- Hash passwords with bcrypt
- Create JWT tokens
- Set httpOnly cookies

### 3. Connect Dashboard to Real Data

- Fetch usage stats from product API
- Store Epic credentials encrypted in PostgreSQL
- Implement API key generation
- Add billing integration with Stripe

### 4. Connect Blog to Strapi

Update `website/src/routes/blog/+page.svelte` to fetch from Strapi:

```typescript
export async function load({ fetch }) {
  const res = await fetch('http://localhost:1337/api/blog-posts?populate=*');
  const data = await res.json();
  return { posts: data.data };
}
```

## 🔐 Security Notes

### Current Security Features:
- ✅ Password fields use type="password"
- ✅ HTTPS ready (configure in production)
- ✅ Environment variables for secrets
- ✅ CORS configuration in Strapi
- ✅ SQL injection prevention (use parameterized queries)

### TODO Before Production:
- [ ] Change all default secrets in `.env`
- [ ] Enable HTTPS/TLS
- [ ] Add rate limiting to auth endpoints
- [ ] Implement CSRF protection
- [ ] Add input sanitization
- [ ] Set up session management with secure cookies
- [ ] Enable Strapi API token authentication

## 📊 Database Schema

The `init.sql` creates these tables:

**organizations:**
- Epic credentials (encrypted)
- Subscription tier
- Usage limits

**users:**
- Linked to organizations
- Email/password authentication

**api_keys:**
- For product API access
- Tracked usage

**usage_stats:**
- Daily metrics per organization

## 🎯 Testing Your Setup

### 1. Test Landing Page
- Navigate to http://localhost:3000
- Check responsive design (resize browser)
- Click navigation links
- Verify all sections render

### 2. Test Auth Flow
- Go to http://localhost:3000/auth/signup
- Fill in the form (note: backend not yet connected)
- Check form validation

### 3. Test Dashboard
- Navigate to http://localhost:3000/dashboard
- Explore all sidebar links
- Try the Epic credentials form
- Check mobile responsiveness

### 4. Test Strapi
- Go to http://localhost:1337/admin
- Create your admin account
- Explore the Content-Type Builder
- Test creating content types

## 🐛 Troubleshooting

### Docker Issues

**Services won't start:**
```bash
# Check if ports are already in use
netstat -ano | findstr :3000
netstat -ano | findstr :1337
netstat -ano | findstr :5432

# Stop and remove containers
npm run docker:down

# Restart
npm run docker:up
```

**PostgreSQL connection failed:**
```bash
# Check if PostgreSQL is running
docker ps

# View PostgreSQL logs
docker logs healthconnector-postgres
```

### Development Issues

**Module not found:**
```bash
# Reinstall dependencies
cd website && npm install
cd ../cms && npm install
```

**Port already in use:**
- Change ports in `docker-compose.yml` or `.env`
- Or stop the conflicting service

## 📞 Need Help?

- Check the main [README.md](./README.md)
- Review Strapi docs: https://docs.strapi.io
- Review SvelteKit docs: https://kit.svelte.dev

## 🎉 You're Ready!

Your development environment is now set up. The foundation is in place - now you can:
- Customize the design
- Add more features to the dashboard
- Create blog content in Strapi
- Implement the backend authentication
- Connect to the FastAPI product

Happy coding! 🚀

