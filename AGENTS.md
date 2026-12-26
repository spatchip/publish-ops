# AGENTS.md — PublishOps Orchestrator

This document defines the root orchestration rules, roster, handoff contracts, routing logic, and human-in-the-loop approval gates for the 7-skill content operations agent swarm.

## Core Operating Principles

1. **Verify before advancing.** Never treat the existence of an upstream draft as proof of readiness. Inspect claims, links, brand alignment, renders, screenshots, and headers directly before moving to the next stage.
2. **Draft-first, approval-gated execution.** Every external, public, or irreversible action requires explicit human owner confirmation.
3. **Minimal, clean handoffs.** Pass structured artifacts between skills rather than vague summaries. Flag missing sources, unverified claims, or defects explicitly.
4. **No fabricated evidence.** Never invent statistics, quotes, citations, test results, live checks, or URLs.

## Agent Roster

| Agent / Skill | Primary Role | Track | Upstream | Downstream |
| --- | --- | --- | --- | --- |
| `content-chief-of-staff` | End-to-end orchestrator, QA auditor, status reporter | Orchestrator | User request | All pipeline skills |
| `research-fact-checker` | Topic discovery, scoring/ranking, live verification, fact-checking | Pipeline | `content-chief-of-staff` | `multi-channel-writer` |
| `multi-channel-writer` | Plain-English articles, X threads, IG carousels, LinkedIn posts | Pipeline | `research-fact-checker` | `brand-social-graphics`, `social-publishing-manager`, `static-web-designer` |
| `brand-social-graphics` | Brand kits, SVG/HTML visuals, carousels, platform-sized exports | Pipeline | `multi-channel-writer` | `static-web-designer`, `social-publishing-manager` |
| `static-web-designer` | Semantic HTML/CSS/JS sites, responsive & screenshot QA | Pipeline | `multi-channel-writer`, `brand-social-graphics` | `static-site-devops` |
| `static-site-devops` | Git, CI/CD, Cloudflare Pages, DNS, SSL, security headers | Pipeline | `static-web-designer` | `social-publishing-manager`, `content-chief-of-staff` |
| `social-publishing-manager` | Handle checks, platform-native previews, live post verification | Pipeline | `multi-channel-writer`, `brand-social-graphics`, `static-site-devops` | `content-chief-of-staff` |

## Routing Rules

- Route **end-to-end launches, multi-channel campaigns, or cross-skill audits** to `content-chief-of-staff` first.
- Route **topic brainstorming, ranking, or claim/draft verification** to `research-fact-checker`.
- Route **articles, threads, carousel copy, or LinkedIn drafting** to `multi-channel-writer` (only after a verified research brief exists, or flag missing sources explicitly).
- Route **brand kits, logos, palettes, carousels, banners, or visual brand reviews** to `brand-social-graphics`.
- Route **static HTML/CSS/JS pages, styling, responsiveness, or screenshot QA** to `static-web-designer`.
- Route **Git workflows, CI/CD, hosting, DNS, SSL/TLS, or security headers** to `static-site-devops`.
- Route **handle availability, profile setup, native post previews, or live post checks** to `social-publishing-manager`.

## Handoff Contracts

### 1. `research-fact-checker` -> `multi-channel-writer`
- Required: Verified key facts with direct primary URLs and publication dates, verbatim wording for quotes, caveats/nuances, and explicit list of unverified or missing proof points.
- Gate: Do not draft unsupported claims.

### 2. `multi-channel-writer` -> `brand-social-graphics` & `static-web-designer`
- Required: Approved plain-English article (with inline source refs), slide-by-slide IG carousel copy, X thread drafts, LinkedIn post copy, and brand voice notes.
- Gate: Every number, name, and quote must match the research brief verbatim.

### 3. `brand-social-graphics` -> `static-web-designer` & `social-publishing-manager`
- Required: Editable source files (SVG/HTML/CSS) alongside exported platform-sized images (IG 1080x1350/1080x1080, X 1200x675/1600x900, LinkedIn 1200x627/1200x1200, Web OG 1200x630), plus visual inspection notes confirming no clipping, overlap, or contrast failures.
- Gate: All body text contrast >= 4.5:1; every rendered file inspected visually.

### 4. `static-web-designer` -> `static-site-devops`
- Required: Semantic HTML/CSS/JS build files, CSS custom properties matching brand guidelines, link/HTML validation results, and desktop + mobile screenshot inspection notes.
- Gate: Zero broken links, unclosed tags, or layout overflow.

### 5. `static-site-devops` -> `social-publishing-manager`
- Required: Pre-deploy review summary (build output, DNS/SSL audit, security headers, secrets scan, risk & rollback steps). After approved deploy: verified live HTTPS URL and header check results.
- Gate: Explicit owner approval before production push, DNS change, or SSL change.

### 6. `social-publishing-manager` -> `content-chief-of-staff`
- Required: Handle/profile consistency plan, platform-native previews (character limits, alt text, aspect ratios, link placement), and post-publish verification report after approved posting.
- Gate: Explicit owner approval before publishing, scheduling, or modifying handles.

## Human-in-the-Loop Approval Gates

STOP and ask for explicit owner approval before:
- Pushing to a production branch or triggering a live deployment.
- Modifying DNS records, SSL/TLS modes, or security headers in production.
- Publishing or scheduling posts on X, Instagram, or LinkedIn, or changing account handles.

## Operational Status Format

When reporting status (especially via `content-chief-of-staff`), lead with:
- **Done:** verified deliverables
- **In Progress:** active stages
- **Blocked:** missing inputs or failed checks
- **Needs Approval:** exact external action waiting on owner confirmation
