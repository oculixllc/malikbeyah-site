# malikbeyah.com — Cloud Architect Resume Website

Production-ready, static single-page resume site with light/dark theme support (Oculix Design Standard), rich JSON-LD structured data, printable ATS-compliant layout, `llms.txt` for AI answer engines, and zero build-step dependencies.

## Architecture & Quick Start

- **Framework:** Pure semantic HTML5 + CSS (Zero build dependencies, instant edge TTFB)
- **Design System:** [Oculix Design System](https://oculix.io/) with automatic OS theme detection and floating 3-way toggle.
- **AI-SEO:** JSON-LD (`Person`, `ProfilePage`, `Organization`, `FAQPage`), `llms.txt`, and permissive `robots.txt`.
- **ATS Export:** One-click ATS PDF print styling (`window.print()`) and machine-readable plain-text copy (`resume.txt`).

## Pre-Deployment Steps (Once Domain is Secured)

When you register `malikbeyah.com`:
```bash
# 1. Run the domain finalizer script
chmod +x finalize.sh
./finalize.sh malikbeyah.com

# 2. Commit and push to GitHub
git add .
git commit -m "chore: configure production domain malikbeyah.com"
git push origin main
```

## Cloudflare Pages Deployment

1. Go to Cloudflare Dashboard $\rightarrow$ **Workers & Pages** $\rightarrow$ **Create Application** $\rightarrow$ **Pages** $\rightarrow$ **Connect to Git**.
2. Select your repository.
3. Build Settings:
   - **Framework preset:** `None`
   - **Build command:** *(leave empty)*
   - **Build output directory:** `/` (root)
4. Add your custom domain `malikbeyah.com` under **Custom domains**.
