# Netlify Deployment Guide

This application can be deployed to Netlify using two different approaches:

## Option 1: Server-Side Rendering with Netlify Functions (Recommended)

This is the default and recommended approach that provides full functionality including real-time features.

### What's included:
- Full Next.js functionality
- Server-side rendering
- API routes
- Real-time features

### Deployment steps:
1. Connect your Git repository to Netlify or drag and drop your project folder
2. Netlify will automatically detect the build settings from [netlify.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.toml):
   - Build command: `next build`
   - Publish directory: `.next`

### Troubleshooting the "Page Not Found" Error:
If you're seeing a "Page Not Found" error after deployment, it's likely due to one of these reasons:

1. **Windows Build Issue**: If you built the project on Windows and encountered symlink errors, the build may be incomplete.
   - Solution: Use the static export option (Option 2 below) or build on a Unix-like system (Linux/Mac)

2. **Missing Netlify Plugin**: The Netlify Next.js plugin is required for SSR applications.
   - Solution: Ensure `@netlify/plugin-nextjs` is installed as a dev dependency

3. **Incorrect Publish Directory**: Make sure Netlify is publishing from the correct directory.
   - Solution: Check that the publish directory is set to `.next` in your [netlify.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.toml)

## Option 2: Static Export (Alternative Solution for Windows Users)

For a fully static site that works without server-side functions and avoids Windows symlink issues.

### What's included:
- Pre-rendered static pages
- Faster loading times
- Lower hosting costs
- Works on all platforms including Windows

### Deployment steps:
1. Rename configuration files:
   ```bash
   mv netlify.toml netlify.ssr.toml
   mv netlify.static.toml netlify.toml
   ```

2. Rename page files:
   ```bash
   mv app/track/\[trackingCode\]/page.tsx app/track/\[trackingCode\]/page.server.tsx
   mv app/track/\[trackingCode\]/page.static.tsx app/track/\[trackingCode\]/page.tsx
   ```

3. Update [package.json](file:///c%3A/Users/User/Downloads/tour-agency-app/package.json) build script to: `"build": "next build && next export"`

4. Deploy with these settings:
   - Build command: `next build && next export`
   - Publish directory: `out`

## Environment Variables

Make sure to set any required environment variables in Netlify's dashboard:
- Site settings → Build & deploy → Environment

## Need Help?

Refer to [DEPLOYMENT.md](file:///c%3A/Users/User/Downloads/tour-agency-app/DEPLOYMENT.md) for detailed instructions or check the [Netlify documentation](https://docs.netlify.com/) for more information.