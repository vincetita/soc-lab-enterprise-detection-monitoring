# Custom Domain Setup – vincentita.dev

This guide prepares the GitHub Pages site for a custom domain.

## Included in the site folder

A `CNAME` file is already provided in `site/CNAME` with:

```text
vincentita.dev
```

## Typical DNS setup

### Option A – apex domain
Point the root domain to GitHub Pages using the IP addresses recommended in GitHub Pages documentation.

### Option B – www subdomain
Create a `CNAME` record for `www` pointing to your GitHub Pages hostname.

## Practical recommendation

Use:
- `vincentita.dev` as the portfolio root
- optionally redirect `www.vincentita.dev` to the apex domain

## After DNS is set

1. Open the GitHub repository settings
2. Enable GitHub Pages
3. Set the custom domain to `vincentita.dev`
4. Enforce HTTPS once the certificate is provisioned

## Portfolio suggestion

Use the custom domain in applications, your CV, and LinkedIn. It instantly makes the project feel more polished and intentional.
