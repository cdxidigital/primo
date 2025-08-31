#!/bin/bash

# Make sure we're in the right directory
cd "$(dirname "$0")"

# Build the backend first so we can import from dist
echo "Building backend..."
npx esbuild server/index.ts \
  --platform=node \
  --packages=external \
  --bundle \
  --format=esm \
  --outdir=dist \
  --external:@neondatabase/serverless \
  --external:bcrypt \
  --external:jsonwebtoken

# Build the frontend
echo "Building frontend with Vite..."
npm run build

# Create netlify functions directory
mkdir -p netlify/functions

# Build the Netlify function with proper imports
echo "Building backend for Netlify Functions..."
npx esbuild netlify/api.ts \
  --platform=node \
  --packages=external \
  --bundle \
  --format=cjs \
  --outfile=netlify/functions/api.js \
  --external:@neondatabase/serverless \
  --external:bcrypt \
  --external:jsonwebtoken \
  --external:serverless-http

echo "Build complete! Files ready for Netlify deployment."