# HealthConnector.ai CMS

Strapi v4 headless CMS for managing content for HealthConnector.ai marketing website.

## Getting Started

### Development

```bash
npm install
npm run develop
```

The Strapi admin panel will be available at: http://localhost:1337/admin

On first launch, you'll be prompted to create an admin user.

### Content Types

**Blog Posts:**
- Title, slug, content, excerpt
- Cover image, author, categories, tags
- SEO metadata

**Testimonials:**
- Customer name, organization, role
- Quote, avatar
- Featured flag

**Categories & Tags:**
- Name, slug, description

## API Endpoints

Once content types are created, they'll be available at:

- `GET /api/blog-posts` - List all blog posts
- `GET /api/blog-posts/:id` - Get single blog post
- `GET /api/testimonials?filters[featured][$eq]=true` - Get featured testimonials
- `GET /api/categories` - List all categories
- `GET /api/tags` - List all tags

## Populate Relations

To include related data (author, categories, cover image):

```
GET /api/blog-posts?populate=*
```

## Authentication

The website uses Strapi's built-in authentication for user management:

- `POST /api/auth/local` - Login
- `POST /api/auth/local/register` - Register
- `GET /api/users/me` - Get current user

## Environment Variables

See `.env.example` for required configuration.

