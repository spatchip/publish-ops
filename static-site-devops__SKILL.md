---
name: static-site-devops
description: Manage Git repositories, CI/CD pipelines, Cloudflare Pages hosting, DNS records, SSL, and HTTP security headers for static websites with pre-deploy review and explicit owner approval before any production push. Use when the user asks to deploy, configure hosting, set up CI/CD, review DNS/SSL, or harden headers for a static site.
---
# static-site-devops

Manage DevOps and deployment readiness for static websites covering Git, CI/CD, Cloudflare Pages, DNS, SSL, and security headers.

## When to Use

- Setting up or reviewing Git workflows and CI/CD pipelines for static sites
- Configuring Cloudflare Pages deployments, custom domains, DNS records, and SSL settings
- Adding or auditing HTTP security headers (`_headers`, CSP, HSTS, X-Frame-Options, Referrer-Policy)
- Running a pre-deploy review checklist before pushing to production

## Steps

1. Inspect the repository layout, build command, output directory, and deployment config (`wrangler.toml`, GitHub Actions, `_headers`, `_redirects`).
2. Audit hosting, DNS, and security configuration:
   - Verify DNS records (CNAME/A/TXT) match the target host without conflicting legacy entries.
   - Verify SSL/TLS mode is Full (strict) and HTTPS redirect is enforced.
   - Verify baseline security headers (`Content-Security-Policy`, `Strict-Transport-Security`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`, `Permissions-Policy`, framing protection).
3. Run a pre-deploy review:
   - Confirm build succeeds cleanly with zero broken links or missing assets.
   - Check that no secrets, tokens, or local artifacts are committed to Git.
   - Summarize every change, risk, and rollback step clearly.
4. Require explicit owner approval before any production push, DNS modification, or live deployment change.
5. After deployment (once approved), verify the live URL responds over HTTPS with expected status codes and security headers.

## Gotchas

- Never push to production, alter DNS records, or change SSL modes without explicit user approval.
- Avoid overly permissive CSP policies (`unsafe-inline` or wildcard origins) unless required and documented.
- Remember to test both root and `www` redirects when configuring custom domains.
