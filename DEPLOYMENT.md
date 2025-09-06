# Deployment to Netlify

This application is ready to be deployed to Netlify. You have two options for deployment:

## Option 1: Server-Side Rendering (Recommended)
This is the default deployment method that supports all features including real-time tracking.

### Prerequisites
- A Netlify account (free at [netlify.com](https://netlify.com))
- This repository code

### Deployment Steps

1. **Login to Netlify**
   - Go to [netlify.com](https://netlify.com) and log in to your account

2. **Create a New Site**
   - Click "Add new site" → "Import an existing project"
   - Choose your preferred method to connect your code:
     - Connect to Git provider (GitHub, GitLab, Bitbucket)
     - Or drag and drop your site folder

3. **Configure Build Settings**
   If you're using Git integration, Netlify will auto-detect the settings:
   - Build command: `next build`
   - Publish directory: `.next` (will be auto-configured by Netlify's Next.js plugin)

   The [netlify.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.toml) file in this repository already contains these settings.

4. **Environment Variables**
   If your application uses environment variables:
   - Go to Site settings → Build & deploy → Environment
   - Add any required environment variables

5. **Deploy**
   - Click "Deploy site"
   - Netlify will build and deploy your site

## Option 2: Static Export
If you prefer a fully static site or are having issues with the SSR deployment:

1. Rename the files:
   - Rename [netlify.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.toml) to `netlify.ssr.toml`
   - Rename [netlify.static.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.static.toml) to [netlify.toml](file:///c%3A/Users/User/Downloads/tour-agency-app/netlify.toml)
   - Rename `app/track/[trackingCode]/page.tsx` to `app/track/[trackingCode]/page.server.tsx`
   - Rename `app/track/[trackingCode]/page.static.tsx` to `app/track/[trackingCode]/page.tsx`

2. Update [package.json](file:///c%3A/Users/User/Downloads/tour-agency-app/package.json) build script to: `"build": "next build && next export"`

3. Deploy using the same Netlify steps but with:
   - Build command: `next build && next export`
   - Publish directory: `out`

## Troubleshooting Common Issues

### "Page Not Found" Error
If you're seeing a "Page Not Found" error after deployment:

1. **Check Build Logs**: Verify that the build completed successfully without errors
2. **Windows Users**: If you built on Windows and saw symlink errors, use Option 2 (Static Export)
3. **Publish Directory**: Ensure Netlify is publishing from the correct directory (`.next` for SSR, `out` for static)
4. **Netlify Plugin**: Make sure `@netlify/plugin-nextjs` is installed as a dev dependency

### Build Failures
If the build fails:
1. Check that all dependencies are properly installed
2. Verify Node.js version compatibility (use Node 18+)
3. Ensure environment variables are set correctly

## Notes
- This project uses the Netlify Next.js plugin for optimal compatibility
- The application will automatically rebuild and redeploy when you push changes to your connected repository
- Custom domains and SSL certificates are free with Netlify

## Troubleshooting
If you encounter issues:
1. Check that all environment variables are properly set
2. Verify the build logs in Netlify for any errors
3. Ensure your Node.js version in Netlify matches your local version (via Environment settings)