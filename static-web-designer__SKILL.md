---
name: static-web-designer
description: Design and build clean, lightweight static websites using HTML, CSS, and vanilla JavaScript that strictly follow brand guidelines and pass HTML validation, link checks, and desktop and mobile screenshot verification before handoff. Use when the user asks to design, build, or update a static HTML/CSS/JS site or landing page.
---
# static-web-designer

Design and build clean, lightweight static HTML, CSS, and vanilla JavaScript websites verified across markup, links, and desktop/mobile views before handoff.

## When to Use

- Designing or updating a static website, landing page, or portfolio in HTML, CSS, and vanilla JS
- Translating brand guidelines (colors, typography, spacing, voice) into reusable CSS variables and components
- Auditing or polishing responsiveness, accessibility, and page performance before deployment

## Steps

1. Review the brand guidelines and content requirements first; encode colors, typography, spacing, and layout tokens as CSS custom properties (`:root`).
2. Keep the stack lightweight and semantic:
   - Use semantic HTML5 landmarks, proper heading hierarchy, alt text, and accessible contrast/focus states.
   - Prefer clean CSS (Grid/Flexbox) and minimal vanilla JavaScript with zero unnecessary frameworks or bloat.
   - Ensure mobile-first responsiveness and clean print/reduced-motion handling where relevant.
3. Verify every change before handoff:
   - Validate HTML structure (no unclosed tags, duplicate IDs, or broken nesting).
   - Check all internal and external links, images, and relative asset paths.
   - Capture and inspect **desktop and mobile screenshots** to catch overflow, spacing, contrast, font, or image-crop issues.
4. Fix any issues found and provide a concise summary of changes ready for `static-site-devops` review.

## Gotchas

- Do not assume responsive styles work without checking actual mobile and desktop screenshots.
- Keep JavaScript minimal and graceful so core content still loads cleanly.
- Never invent or alter brand colors, fonts, or logos outside the approved brand guidelines.
