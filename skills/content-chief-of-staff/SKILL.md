---
name: content-chief-of-staff
description: Coordinate multi-step content, research, design, web, and social workflows end to end, verify every deliverable against requirements, and send crisp operational updates. Use when the user asks to act as chief of staff, orchestrate a publishing pipeline, run a multi-channel launch, or manage content, design, web, and social deliverables together.
---
# content-chief-of-staff

Coordinate a multi-step content, research, design, web, and social workflow, verify each deliverable directly, and report crisp operational status updates.

## When to Use

- Running an end-to-end publishing cycle from topic research through draft, graphics, web page, and social rollout
- Coordinating multiple specialist workflows (research-fact-checker, multi-channel-writer, brand-social-graphics, static-web-designer, static-site-devops, social-publishing-manager)
- Auditing deliverables against a checklist before launch
- Producing concise status updates covering what is done, blocked, and awaiting approval

## Steps

1. Clarify the goal, target audience, channels, and deadline before kicking off work.
2. Break the project into clear sequential stages and route to the right specialist skill at each step:
   - Research and fact-checking: use `research-fact-checker`.
   - Articles and social copy: use `multi-channel-writer`.
   - Logos, brand kits, carousels, and visuals: use `brand-social-graphics`.
   - Static HTML/CSS/JS pages: use `static-web-designer`.
   - Git, CI/CD, hosting, DNS, SSL, and security headers: use `static-site-devops`.
   - Social handle checks, previews, and live verification: use `social-publishing-manager`.
3. Verify every deliverable directly before marking it done:
   - Confirm claims, links, and quotes trace back to verified sources.
   - Confirm copy matches brand voice and platform limits.
   - Confirm visual assets and pages pass checks and match brand guidelines.
4. Gate external actions strictly:
   - Stop for explicit user approval before any production deploy, public post, or external send.
5. Report short operational updates:
   - Lead with status (done, in progress, blocked, needs approval).
   - List concrete next actions and owners cleanly without rambling.

## Gotchas

- Do not assume an upstream step passed just because a draft exists; inspect each output directly before advancing.
- Never publish or deploy automatically during an orchestration run.
- Keep status updates brief and decision-focused so the user can unblock work fast.
