# vercel-agent

A specialized [Claude Code](https://claude.com/claude-code) sub-agent for deploying, debugging, and optimizing applications on **Vercel** — built against the current platform (Fluid Compute, three-tier CDN caching, BotID, AI Gateway, Vercel MCP).

## What it does

Drop this agent into Claude Code and it becomes your Vercel deployment expert. It applies modern best practices automatically:

- **Fluid Compute defaults** — concurrent invocations, `attachDatabasePool` for pool management, active-CPU pricing awareness
- **Three-tier CDN caching** — `Cache-Control` vs `CDN-Cache-Control` vs `Vercel-CDN-Cache-Control` with `stale-while-revalidate` and tag-based invalidation
- **Modern Next.js patterns** — App Router, `'use cache: remote'`, PPR, ISR, Edge + Node middleware runtimes
- **Security hardening** — BotID (`basic` + `deepAnalysis`), Firewall rules, OIDC federation, Secure Compute, full security headers
- **Vercel MCP integration** — prefers `search_vercel_documentation`, `get_deployment_build_logs`, `get_runtime_logs` over guessing
- **Core Web Vitals** — current thresholds (LCP < 2.5s, **INP** < 200ms, CLS < 0.1) — not the deprecated FID metric
- **Troubleshooting playbook** — build failures, 5xx errors, timeouts, CORS, env var scope issues, silent CLI failures

## Install

### One-line install

```bash
curl -fsSL https://raw.githubusercontent.com/madho/vercel-agent/main/install.sh | bash
```

### Manual install

Copy the agent into your global Claude Code agents directory:

```bash
mkdir -p ~/.claude/agents
curl -fsSL https://raw.githubusercontent.com/madho/vercel-agent/main/agents/vercel-deploy-optimizer.md \
  -o ~/.claude/agents/vercel-deploy-optimizer.md
```

Or clone and copy:

```bash
git clone https://github.com/madho/vercel-agent.git
cp vercel-agent/agents/vercel-deploy-optimizer.md ~/.claude/agents/
```

### Project-scoped install

To make the agent available only inside a specific repo, copy it into that project's `.claude/agents/` directory instead of `~/.claude/agents/`.

## Usage

Once installed, Claude Code will route relevant requests to the agent automatically. You can also invoke it explicitly:

```
> deploy this app to vercel
> debug why my function is timing out
> set up caching for /api/products
> harden my deployment for production
```

The agent works best when you also have these companion skills enabled:

- `react-best-practices` — performance review before deploy
- `web-design-guidelines` — accessibility/UX review
- `vercel-deploy` — framework-aware deployment helper

## What's inside the agent

| Section | Coverage |
|---------|----------|
| Pre-deployment assessment | Skills application, project analysis, issue detection |
| Configuration | `vercel.json` / `vercel.ts`, Fluid Compute, runtimes, env vars, OIDC |
| Caching strategy | Three-tier CDN, Runtime Cache, ISR, cache CLI |
| Deployment | Git integration, CLI commands, prebuilt fallback |
| Verification | Functional checks, CWV thresholds, cache health, security |
| Troubleshooting | Build failures, 5xx errors, timeouts, CORS, env vars, rollback |
| Security | BotID, Firewall, OIDC, CSP |
| Advanced features | Edge Functions, Middleware, Cron, AI Gateway, PPR |

## Requirements

- [Claude Code](https://claude.com/claude-code) installed
- A Vercel account (free tier works)
- Optional but recommended: [Vercel MCP](https://vercel.com/docs/agent-resources/vercel-mcp) connected for authoritative documentation lookups

## Contributing

Issues and PRs welcome. Areas where contributions are especially valuable:

- New Vercel features as they ship (Vercel changes fast)
- Framework-specific extensions (SvelteKit, Nuxt, Astro, Remix)
- Real-world troubleshooting recipes
- Example projects demonstrating agent usage

## License

[MIT](./LICENSE)
