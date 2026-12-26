# PublishOps

A reusable, open-source 7-skill agent swarm for end-to-end content operations. Each skill is packaged as a clean, standalone `SKILL.md` file with explicit handoff contracts and human-in-the-loop approval gates.

## Architecture

```text
                           ┌──────────────────────────┐
                           │  content-chief-of-staff  │
                           │      (Orchestrator)      │
                           └─────────────┬────────────┘
                                         │
          ┌──────────────────────────────┼──────────────────────────────┐
          ▼                              ▼                              ▼
┌───────────────────┐          ┌───────────────────┐          ┌───────────────────┐
│ research-fact-    │          │ multi-channel-    │          │ brand-social-     │
│ checker           │─────────▶│ writer            │─────────▶│ graphics          │
│                   │  Brief   │                   │  Drafts  │                   │
└───────────────────┘          └───────────────────┘          └─────────┬─────────┘
                                                                        │ Visuals
                                                                        ▼
┌───────────────────┐          ┌───────────────────┐          ┌───────────────────┐
│ social-publishing-│          │ static-site-      │          │ static-web-       │
│ manager           │◀─────────│ devops            │◀─────────│ designer          │
│  [GATE: Post]     │  Live    │  [GATE: Deploy]   │  Build   │                   │
└───────────────────┘   URL    └───────────────────┘          └───────────────────┘
```

```mermaid
flowchart TD
    COS["content-chief-of-staff<br/>(Orchestrator)"]

    RFC["research-fact-checker<br/>(Research & Verification)"]
    MCW["multi-channel-writer<br/>(Articles & Social Copy)"]
    BSG["brand-social-graphics<br/>(Brand Kit & Visuals)"]
    SWD["static-web-designer<br/>(HTML/CSS/JS Sites)"]
    SSD["static-site-devops<br/>(Git, CI/CD, DNS, SSL)"]
    SPM["social-publishing-manager<br/>(Handles, Previews & Checks)"]

    COS --> RFC
    RFC -->|"Verified Research Brief"| MCW
    MCW -->|"Articles & Social Drafts"| BSG
    BSG -->|"Brand Assets & Carousels"| SWD
    SWD -->|"Verified Static Build"| SSD
    SSD -->|"Approval Gate: Production Deploy"| SPM
    SPM -.->|"Approval Gate: Public Post"| COS
    COS -.->|"Status & QA Audits"| MCW
    COS -.->|"Status & QA Audits"| BSG
    COS -.->|"Status & QA Audits"| SWD
    COS -.->|"Status & QA Audits"| SSD
```

## Skill Roster

| Skill | Role | Track | Approval Gate |
| --- | --- | --- | --- |
| [`content-chief-of-staff`](skills/content-chief-of-staff/SKILL.md) | Orchestrates workflows, verifies deliverables, reports status | Orchestrator | Required before any deploy, post, or external send |
| [`research-fact-checker`](skills/research-fact-checker/SKILL.md) | Discovers timely topics, ranks sources, fact-checks drafts | Pipeline | Read-only research; flags unverified claims |
| [`multi-channel-writer`](skills/multi-channel-writer/SKILL.md) | Writes plain-English articles, X threads, IG carousels, LinkedIn posts | Pipeline | Drafts only; never posts automatically |
| [`brand-social-graphics`](skills/brand-social-graphics/SKILL.md) | Builds brand kits, logos, carousels, and platform-sized visuals in code | Pipeline | Visual inspection required; never posts unapproved work |
| [`static-web-designer`](skills/static-web-designer/SKILL.md) | Builds lightweight semantic HTML/CSS/JS sites verified on desktop & mobile | Pipeline | Screenshot & link verification before handoff |
| [`static-site-devops`](skills/static-site-devops/SKILL.md) | Manages Git, CI/CD, Cloudflare Pages, DNS, SSL, and security headers | Pipeline | Owner approval required before production push/DNS/SSL change |
| [`social-publishing-manager`](skills/social-publishing-manager/SKILL.md) | Manages handles, platform-native previews, and live post checks | Pipeline | Explicit approval required before posting or handle changes |

## Repository Structure

```text
publish-ops/
├── README.md
├── AGENTS.md
├── swarm.yaml
├── LICENSE
├── .gitignore
├── scripts/
│   └── install_skills.sh
└── skills/
    ├── brand-social-graphics/
    │   └── SKILL.md
    ├── content-chief-of-staff/
    │   └── SKILL.md
    ├── multi-channel-writer/
    │   └── SKILL.md
    ├── research-fact-checker/
    │   └── SKILL.md
    ├── social-publishing-manager/
    │   └── SKILL.md
    ├── static-site-devops/
    │   └── SKILL.md
    └── static-web-designer/
        └── SKILL.md
```

## Quickstart

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd publish-ops
```

### 2. Preview skill installation (`--dry-run`)

```bash
./scripts/install_skills.sh --target ~/.agent-skills --dry-run
```

### 3. Install skills locally

```bash
./scripts/install_skills.sh --target ~/.agent-skills
```

By default, the installer prompts before overwriting any existing skill directory. Pass `--yes` only when you intentionally want to overwrite existing copies in the target directory.

### 4. Use with your agent runtime

Load `AGENTS.md` as your root orchestrator instructions, parse `swarm.yaml` if your tooling supports manifest-driven routing, and register each `skills/<skill-name>/SKILL.md` file in your agent platform.

## Human-in-the-Loop Approval Gates

No agent in this swarm is authorized to execute irreversible or public external actions without explicit owner approval:

1. **Production deploys & infrastructure (`static-site-devops`)** — Pushing to production branches, altering DNS records, changing SSL/TLS modes, or modifying live hosting settings.
2. **Public social publishing (`social-publishing-manager`, `multi-channel-writer`, `brand-social-graphics`)** — Publishing posts, scheduling threads, or modifying social profile handles/bios.
3. **Orchestrator launch sign-off (`content-chief-of-staff`)** — Advancing past pre-launch review only after direct inspection of sources, copy, visuals, build output, and security headers.

## Customization Guide

- **Add a brand voice or design system:** Create a `brand/` directory (e.g., `brand/tokens.json` or `brand/voice.md`) and reference it in `AGENTS.md`, `multi-channel-writer`, `brand-social-graphics`, and `static-web-designer`.
- **Swap hosting or social channels:** Update the platform sections inside `skills/static-site-devops/SKILL.md` and `skills/social-publishing-manager/SKILL.md`, then mirror the updated handoffs in `swarm.yaml`.
- **Add or remove skills:** Add a new `skills/<new-skill>/SKILL.md` with valid `name` and `description` YAML frontmatter, register it in `swarm.yaml`, and add routing rules in `AGENTS.md`.
- **Keep working copies isolated:** Treat this repository as a shareable template or upstream source of truth; install duplicates into your local skills directory rather than editing in place if you want clean upgrades.

## License

Released under the [MIT License](LICENSE).
