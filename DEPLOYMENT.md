# Primo Pools - Netlify Deployment Guide

This guide covers deploying the Primo Pools full-stack application to Netlify.

## Prerequisites

1. **Database Setup**: Set up a production PostgreSQL database (recommended: Neon, Supabase, or Railway)
2. **Environment Variables**: Configure production environment variables
3. **Netlify Account**: Create a Netlify account and connect your repository

## Environment Variables

Configure these environment variables in your Netlify dashboard:

### Required Database Variables
```
DATABASE_URL=postgresql://username:password@host:port/database
PGHOST=your-db-host
PGPORT=5432
PGUSER=your-db-user
PGPASSWORD=your-db-password
PGDATABASE=your-db-name
```

### Required API Keys
```
OPENAI_API_KEY=your-openai-api-key
SESSION_SECRET=your-secure-session-secret
```

### Required Replit Auth Variables (if using Replit authentication)
```
REPL_ID=your-repl-id
ISSUER_URL=https://replit.com/oidc
REPLIT_DOMAINS=your-netlify-domain.netlify.app
```

## Deployment Steps

### 1. Build Configuration

The project includes:
- `netlify.toml` - Netlify deployment configuration
- `build-netlify.sh` - Custom build script
- `netlify/api.ts` - Serverless function for backend API

### 2. Database Migration

Before deploying, ensure your production database has the required tables:

```bash
# Set your production DATABASE_URL
export DATABASE_URL="your-production-database-url"

# Push the schema to production
npm run db:push
```

### 3. Deploy to Netlify

#### Option A: Git-based Deployment (Recommended)
1. Push your code to a Git repository (GitHub, GitLab, Bitbucket)
2. Connect the repository to Netlify
3. Set environment variables in Netlify dashboard
4. Deploy automatically triggers

#### Option B: Manual Deployment
1. Run the build script: `./build-netlify.sh`
2. Upload the `dist` folder and `netlify` folder to Netlify
3. Configure environment variables
4. Deploy

### 4. Domain Configuration

After deployment:
1. Configure your custom domain in Netlify
2. Update `REPLIT_DOMAINS` environment variable with your domain
3. Enable HTTPS (automatic with Netlify)

## Production Database Setup

### Option 1: Neon (Recommended)
1. Create account at [neon.tech](https://neon.tech)
2. Create a new project
3. Copy the connection string
4. Set as `DATABASE_URL` in Netlify

### Option 2: Supabase
1. Create project at [supabase.com](https://supabase.com)
2. Go to Settings > Database
3. Copy the connection string
4. Set as `DATABASE_URL` in Netlify

### Option 3: Railway
1. Create project at [railway.app](https://railway.app)
2. Add PostgreSQL service
3. Copy the connection string
4. Set as `DATABASE_URL` in Netlify

## Features Included in Deployment

✅ **Frontend**: React SPA with Tailwind CSS
✅ **Backend API**: Express.js via Netlify Functions
✅ **Database**: PostgreSQL with Drizzle ORM
✅ **Authentication**: Customer portal with JWT
✅ **AI Sales Bot**: OpenAI-powered lead qualification
✅ **File Uploads**: Static asset handling
✅ **Responsive Design**: Mobile-first approach

## API Endpoints Available

- `GET /api/auth/user` - Get current authenticated user
- `POST /api/auth/login` - Customer login
- `POST /api/auth/logout` - Customer logout
- `GET /api/customers/:id/projects` - Get customer projects
- `POST /api/chat` - AI sales bot conversation
- `POST /api/leads/analyze` - Lead analysis

## Troubleshooting

### Build Issues
- Ensure all dependencies are installed
- Check that build script has execute permissions
- Verify Node.js version (requires Node 18+)

### Database Connection Issues
- Verify DATABASE_URL format
- Check database is accessible from external connections
- Ensure SSL is configured if required

### Function Timeout
- Netlify functions have a 10-second timeout on free plans
- Consider upgrading for longer-running operations
- Optimize database queries and API calls

## Monitoring and Analytics

1. **Netlify Analytics**: Built-in traffic and performance monitoring
2. **Function Logs**: View serverless function execution logs
3. **Database Monitoring**: Use your database provider's monitoring tools
4. **Error Tracking**: Consider integrating Sentry or similar service

## Security Considerations

- All environment variables are encrypted in Netlify
- Database connections use SSL by default
- Session secrets should be cryptographically secure
- API keys should be rotated regularly
- Consider implementing rate limiting for production use

## Cost Estimation

### Netlify (Free tier includes):
- 100GB bandwidth
- 125k function invocations
- Custom domain with SSL

### Database Costs:
- **Neon**: Free tier with 512MB storage
- **Supabase**: Free tier with 500MB storage
- **Railway**: $5/month for 1GB

### OpenAI API:
- GPT-5 usage based on conversation volume
- Monitor usage in OpenAI dashboard

## Support

For deployment issues:
1. Check Netlify build logs
2. Verify all environment variables are set
3. Test database connectivity
4. Review function logs for API errors

The application is production-ready with proper error handling, security measures, and scalable architecture.