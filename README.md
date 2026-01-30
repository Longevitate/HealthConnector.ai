# HealthConnector.ai Platform

Marketing website and admin dashboard for the HealthConnector.ai healthcare provider search platform.

## 🏗️ Architecture

**Monorepo Structure:**
- `website/` - SvelteKit frontend (marketing site + dashboard)
- `cms/` - Strapi v4 headless CMS (blog, content management)
- `docker/` - Docker configuration files

**Technology Stack:**
- **Frontend**: SvelteKit + TypeScript + TailwindCSS + Shadcn-svelte
- **CMS**: Strapi v4 + PostgreSQL
- **Database**: PostgreSQL 15
- **Marketing**: Mautic (optional)
- **Deployment**: Docker + Docker Compose

## 🚀 Quick Start

### Prerequisites
- Node.js 20+
- Docker & Docker Compose
- Git

### Initial Setup

1. **Clone and setup environment:**
```bash
cp .env.example .env
# Edit .env with your configuration
```

2. **Start all services:**
```bash
npm run docker:up
```

This starts:
- SvelteKit website: http://localhost:3000
- Strapi CMS: http://localhost:1337
- PostgreSQL: localhost:5432

3. **Access the applications:**
- **Marketing Site**: http://localhost:3000
- **Strapi Admin**: http://localhost:1337/admin (create admin on first visit)

### Development Workflow

**Start development:**
```bash
npm run docker:up       # Start all services
npm run docker:logs     # View logs
```

**Stop services:**
```bash
npm run docker:down     # Stop all services
```

**Work on individual services:**
```bash
cd website && npm run dev    # SvelteKit only
cd cms && npm run develop    # Strapi only
```

## 📁 Project Structure

```
healthconnector-platform/
├── website/                    # SvelteKit application
│   ├── src/
│   │   ├── lib/
│   │   │   ├── components/    # Reusable components
│   │   │   ├── stores/        # Svelte stores
│   │   │   ├── utils/         # Helper functions
│   │   │   └── server/        # Server-side utilities
│   │   ├── routes/            # SvelteKit routes
│   │   │   ├── (public)/      # Public pages (landing, pricing, blog)
│   │   │   ├── (auth)/        # Auth pages (login, signup)
│   │   │   ├── dashboard/     # Protected dashboard routes
│   │   │   └── api/           # API endpoints
│   │   ├── app.html
│   │   └── app.css
│   ├── static/                # Static assets
│   └── package.json
├── cms/                       # Strapi CMS
│   ├── src/
│   │   ├── api/              # Content type definitions
│   │   ├── components/       # Reusable components
│   │   └── extensions/       # Customizations
│   └── package.json
├── docker/
│   └── postgres/
│       └── init.sql          # Database initialization
├── docker-compose.yml
├── .env.example
└── package.json
```

## 🎨 Features

### Public Marketing Pages
- ✅ Landing page with hero, features, testimonials
- ✅ Pricing page with tier comparison
- ✅ Blog with Strapi CMS integration
- ✅ Documentation
- ✅ About & Contact pages

### Authentication
- ✅ Signup/Login with Strapi authentication
- ✅ Password reset flow
- ✅ Protected routes with session management

### Dashboard (Protected)
- ✅ Usage statistics and analytics
- ✅ Epic FHIR credentials management
- ✅ Organization settings
- ✅ API key generation and management
- ✅ Billing and subscription management
- ✅ Team member invitations

### Admin (Strapi)
- ✅ Blog post management
- ✅ Testimonials
- ✅ Content publishing workflow
- ✅ Media library
- ✅ SEO meta management

## 🔐 Environment Variables

See `.env.example` for all required environment variables.

**Critical variables to change in production:**
- `JWT_SECRET` - Session encryption
- `SESSION_SECRET` - Cookie signing
- `APP_KEYS` - Strapi encryption keys
- `POSTGRES_PASSWORD` - Database password
- `STRIPE_SECRET_KEY` - Payment processing

## 🐳 Docker Services

| Service | Port | Description |
|---------|------|-------------|
| website | 3000 | SvelteKit frontend |
| strapi | 1337 | Strapi CMS admin + API |
| postgres | 5432 | PostgreSQL database |
| mautic | 8080 | Marketing automation (optional) |

## 🗄️ Database Schema

**Shared database** (healthconnector_db) used by both website and product API:
- `organizations` - Customer organizations
- `users` - User accounts
- `api_keys` - API access keys
- `usage_stats` - Usage metrics

**Strapi database** (healthconnector_strapi) - managed by Strapi

## 📦 Deployment

### Production Build

```bash
# Build SvelteKit
cd website && npm run build

# Build Strapi
cd cms && npm run build
```

### Deployment Options

**Option 1: DigitalOcean App Platform**
- Deploy directly from GitHub
- Auto-scaling
- Managed PostgreSQL

**Option 2: Azure App Service**
- Container deployment
- Azure Database for PostgreSQL
- Integrated with Epic on Azure

**Option 3: Docker Swarm / Kubernetes**
- Full control
- Multi-region deployment
- High availability

## 🧪 Testing

```bash
# Run tests
npm test

# Type checking
npm run check
```

## 📝 License

MIT

## 🤝 Contributing

1. Create feature branch
2. Make changes
3. Test locally with Docker
4. Submit pull request

## 📞 Support

For issues or questions, contact: support@healthconnector.ai

