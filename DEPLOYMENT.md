# Deployment Guide - Serag Eldin Sabry Portfolio

This guide covers deployment options for the Flutter web portfolio to production environments.

## Pre-Deployment Checklist

- [ ] All code passes `flutter analyze` with no errors
- [ ] Tests pass: `flutter test`
- [ ] Web build successful: `flutter build web --release`
- [ ] All features tested in Chrome, Firefox, Safari, Edge
- [ ] Mobile responsive tested on iOS and Android browsers
- [ ] Contact form tested and Formspree configured
- [ ] Google Analytics ID configured in `web/index.html`
- [ ] Environment variables set appropriately
- [ ] QUICKSTART.md and DEPLOYMENT.md documentation complete

## Build for Production

Create optimized web build:

```bash
flutter build web --release
```

This generates optimized assets in `build/web/`:
- Minified JavaScript
- Optimized images
- Code splitting enabled
- Tree-shaking enabled

## Option 1: Firebase Hosting (Recommended)

### Setup

1. **Install Firebase CLI:**
   ```bash
   npm install -g firebase-tools
   ```

2. **Initialize Firebase:**
   ```bash
   firebase login
   firebase init hosting
   ```

3. **Configure `firebase.json`:**
   ```json
   {
     "hosting": {
       "public": "build/web",
       "ignore": ["firebase.json", "**/.*", "**/node_modules/**"],
       "redirects": [
         {
           "source": "/sitemap.xml",
           "destination": "/sitemap.xml"
         }
       ],
       "rewrites": [
         {
           "source": "**",
           "destination": "/index.html"
         }
       ],
       "headers": [
         {
           "source": "**/*.@(js|css|png|jpg|jpeg|svg|gif|webp|woff|woff2|ttf|eot)",
           "headers": [
             {
               "key": "Cache-Control",
               "value": "max-age=31536000"
             }
           ]
         },
         {
           "source": "/index.html",
           "headers": [
             {
               "key": "Cache-Control",
               "value": "no-cache, no-store, must-revalidate"
             }
           ]
         }
       ]
     }
   }
   ```

### Deploy

```bash
flutter build web --release
firebase deploy
```

### Custom Domain

1. In Firebase Console → Hosting → Connect Domain
2. Follow DNS setup instructions (usually CNAME record)
3. SSL certificate auto-provisioned by Firebase

### Environment Secrets

Store sensitive data in `.env.firebase`:
```
FORMSPREE_ID=your_formspree_id
GA_ID=G-YOUR_GA4_ID
```

## Option 2: Vercel

### Setup

1. **Install Vercel CLI:**
   ```bash
   npm install -g vercel
   ```

2. **Create `vercel.json`:**
   ```json
   {
     "buildCommand": "flutter build web --release",
     "outputDirectory": "build/web",
     "cleanUrls": true,
     "env": {
       "FORMSPREE_ID": "@formspree_id",
       "GA_ID": "@ga_id"
     },
     "headers": [
       {
         "source": "/(.*)",
         "headers": [
           {
             "key": "Cache-Control",
             "value": "no-cache, no-store, must-revalidate"
           }
         ]
       }
     ]
   }
   ```

### Deploy

```bash
flutter build web --release
vercel --prod
```

### Environment Variables

Set in Vercel Dashboard → Settings → Environment Variables

## Option 3: Netlify

### Setup

1. **Install Netlify CLI:**
   ```bash
   npm install -g netlify-cli
   ```

2. **Create `netlify.toml`:**
   ```toml
   [build]
   command = "flutter build web --release"
   publish = "build/web"

   [[redirects]]
   from = "/*"
   to = "/index.html"
   status = 200

   [[headers]]
   for = "/*"
   [headers.values]
   Cache-Control = "no-cache, no-store, must-revalidate"

   [[headers]]
   for = "/**/*.@(js|css|png|jpg|jpeg|svg|gif|webp|woff|woff2|ttf|eot)"
   [headers.values]
   Cache-Control = "max-age=31536000, immutable"

   [[redirects]]
   from = "/sitemap.xml"
   to = "/sitemap.xml"
   status = 200
   ```

### Deploy

```bash
flutter build web --release
netlify deploy --prod --dir=build/web
```

### Custom Domain

1. In Netlify Site settings → Domain management
2. Add custom domain
3. Update DNS records (CNAME or A record)
4. Auto HTTPS enabled

## Environment Configuration

### Development

```bash
export FORMSPREE_ID="dev_form_id"
export GA_ID="G-DEV_ID"
```

### Production

Set these in your hosting platform's environment variables section:
- `FORMSPREE_ID`: Your Formspree form endpoint ID
- `GA_ID`: Your Google Analytics 4 Measurement ID

## SEO & Performance Optimization

### Pre-deployment

1. **Verify Meta Tags:**
   - [ ] Open Graph tags in `web/index.html`
   - [ ] Twitter card tags
   - [ ] Structured data (JSON-LD)

2. **Check Sitemap:**
   - [ ] `web/robots.txt` references `/sitemap.xml`
   - [ ] Dynamic sitemap generation working

3. **Google Analytics:**
   - [ ] GA4 ID configured
   - [ ] Events tracked (form submissions, navigation)

4. **Lighthouse Audit:**
   ```bash
   # Use Chrome DevTools
   # Or: https://developers.google.com/web/tools/lighthouse/
   ```

### Post-deployment

1. **Google Search Console:**
   - Add property
   - Verify ownership (DNS or file)
   - Submit sitemap
   - Monitor indexing

2. **Google Analytics:**
   - Verify property tracking
   - Set up conversion goals
   - Configure user properties

3. **Performance Monitoring:**
   - Monitor Core Web Vitals in Google Search Console
   - Set up alerts for downtime
   - Track page load performance

## Continuous Integration/Deployment

### GitHub Actions Workflow

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Firebase Hosting

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v3

      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.10.7'

      - name: Install dependencies
        run: flutter pub get

      - name: Run tests
        run: flutter test

      - name: Run analyzer
        run: flutter analyze

      - name: Build web
        run: flutter build web --release

      - name: Deploy to Firebase
        uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
          channelId: live
          projectId: 'your-firebase-project-id'
```

## Monitoring & Maintenance

### Health Checks

- [ ] Website loads in all major browsers
- [ ] Contact form submissions working
- [ ] Google Analytics tracking events
- [ ] App store links active
- [ ] Performance metrics within targets

### Regular Tasks

- **Weekly**: Check error logs
- **Monthly**: Review analytics, update content
- **Quarterly**: Security audit, dependency updates
- **Annually**: Full feature review and refresh

## Troubleshooting

### High Bounce Rate
- Check analytics for error events
- Verify page load performance
- Test on slow connections (Chrome DevTools)
- Review user engagement patterns

### Contact Form Issues
- Verify Formspree endpoint
- Check browser console for errors
- Test rate limiting
- Review spam submissions

### Analytics Not Tracking
- Verify GA4 ID in `web/index.html`
- Check script tag is loaded (Chrome DevTools)
- Verify consent (if GDPR required)
- Check browser console for errors

### Performance Degradation
- Run Lighthouse audit
- Check image optimization
- Review bundle size (DevTools)
- Monitor server response times

## Rollback Procedure

### Firebase

```bash
firebase hosting:list
firebase hosting:clone <source-site> <target-site>
```

### Vercel

Automatic rollback available in Deployment dashboard

### Netlify

Automatic rollback to previous deploy

## Security Checklist

- [ ] HTTPS/SSL enabled
- [ ] Security headers configured
- [ ] Rate limiting enabled (Formspree)
- [ ] CORS properly configured
- [ ] Sensitive data not in logs
- [ ] Regular dependency updates
- [ ] No hardcoded API keys
- [ ] GDPR/Privacy policy in place

## Support & Resources

- [Flutter Web Deployment](https://flutter.dev/docs/deployment/web)
- [Firebase Hosting](https://firebase.google.com/docs/hosting)
- [Vercel Deployment](https://vercel.com/docs)
- [Netlify Deployment](https://docs.netlify.com/)
- [Web Performance](https://web.dev/performance/)
- [SEO Starter Guide](https://developers.google.com/search/docs)

## Next Steps After Deployment

1. **Monitor Analytics:**
   - Track user behavior
   - Identify popular content
   - Monitor conversion rates

2. **Gather Feedback:**
   - Contact form submissions
   - User behavior analytics
   - Performance metrics

3. **Continuous Improvement:**
   - Update content regularly
   - Add new projects
   - Optimize performance
   - Improve SEO rankings

4. **Maintenance:**
   - Keep dependencies updated
   - Monitor security issues
   - Regular backups
   - Performance audits
