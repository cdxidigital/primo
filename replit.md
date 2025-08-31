# Primo Pools - Project Documentation

## Project Overview
A visually stunning, interactive website for Primo Pools featuring comprehensive customer portal system, intelligent AI sales bot, and modern responsive design optimized for lead generation and customer management.

## Key Features Implemented
- **Modern Website**: React SPA with Tailwind CSS and Framer Motion animations
- **Customer Portal**: JWT authentication system with project tracking dashboard
- **AI Sales Funnel**: OpenAI-powered chatbot with lead qualification (Name → Location → Project Type → Consultation)
- **Business Focus**: Strict topic validation ensuring only pool-related conversations
- **Responsive Design**: Mobile-first approach with dark mode support
- **Database Integration**: PostgreSQL with Drizzle ORM for customer and project management

## Architecture
- **Frontend**: React 18 + Vite + Tailwind CSS + shadcn/ui components
- **Backend**: Express.js with TypeScript
- **Database**: PostgreSQL with Drizzle ORM
- **Authentication**: JWT-based customer authentication
- **AI Integration**: OpenAI GPT-5 with intelligent fallback responses
- **Deployment**: Netlify-ready with serverless functions

## Recent Changes (January 2025)
### ✅ AI Sales Funnel Enhancement
- Implemented comprehensive lead qualification system
- Added strict business topic validation
- Created 3-step sales funnel: Name → Location → Project Type → Consultation
- Built intelligent conversation flows with Perth suburb recognition
- Added robust off-topic filtering that redirects non-pool conversations

### ✅ Netlify Deployment Package
- Created `netlify.toml` configuration file
- Built `netlify/api.ts` serverless function wrapper
- Added `build-netlify.sh` build script
- Created comprehensive `DEPLOYMENT.md` guide
- Configured environment variable requirements
- Added production database setup instructions

## User Preferences
- Focus on lead generation over pricing display
- Maintain professional, consultation-focused messaging
- Ensure AI chatbot stays strictly on Primo Pools business topics
- Prioritize mobile-responsive design
- Emphasize luxury pool construction and Perth market expertise

## Technical Stack
- **Language**: TypeScript
- **Runtime**: Node.js 18+
- **Framework**: React 18 with Vite
- **Styling**: Tailwind CSS with custom design system
- **Database**: PostgreSQL with Drizzle ORM
- **Authentication**: JWT with Express sessions
- **AI**: OpenAI GPT-5 API integration
- **Deployment**: Netlify with serverless functions

## Development Guidelines
- All pricing content removed in favor of consultation-focused CTAs
- AI sales bot must only discuss Primo Pools business topics
- Lead qualification follows structured conversation flow
- Customer portal requires authentication for project access
- Database operations use Drizzle ORM with proper migrations
- Environment variables properly configured for production deployment

## Deployment Status
**Ready for Production Deployment on Netlify**
- Build configuration complete
- Environment variables documented
- Database schema prepared
- Serverless functions configured
- SSL and domain setup instructions provided

## Business Objectives Achieved
1. **Lead Generation**: AI sales funnel captures prospect information systematically
2. **Professional Presence**: Modern, responsive website showcasing pool expertise
3. **Customer Management**: Secure portal for project tracking and communication
4. **Perth Market Focus**: Local suburb recognition and council requirement awareness
5. **Consultation-Driven**: All interactions guide toward professional consultations

The application successfully transforms website visitors into qualified leads through intelligent conversation flows while maintaining strict business relevance and professional presentation.