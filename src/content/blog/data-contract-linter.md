---
title: Building a Data Contract Linter
date: 2026-03-22T21:25:00.000Z
description: Design thinking for a data contract validation tool
tags: ["data-engineering", "tooling", "product"]
draft: false
---

Good choice. Let me break this down properly — problem, scope, design decisions, and how to make it portfolio-worthy.

---

## The Problem Space

Data contracts are agreements between data producers and consumers defining what data looks like — field names, types, nullability, freshness SLAs, ownership, etc. The ecosystem (Soda, PayPal's OSS spec, Andrew Jones's work) has coalesced around YAML as the dominant format, but there's no standard linter. Teams write contracts, commit them, and find out they're broken at runtime.

The gap: **no lightweight, CI-friendly tool that validates contracts before they cause downstream pain.**

---

## What It Should Do (MVP Scope)

**Core validation:**
- Schema validation — required fields present, correct types, no typos in keys
- Field-level rules — e.g. `nullable: false` fields can't have no default, SLA must be a valid duration string
- Cross-field logic — e.g. if `quality.type: freshness`, then `quality.threshold` must exist
- Multi-file support — lint a whole directory of contracts at once

**Output:**
- Human-readable CLI output (errors, warnings, info — colour coded)
- JSON output mode for CI pipelines
- Exit codes: 0 = pass, 1 = warnings, 2 = errors (standard CI pattern)

**Out of scope for v1:**
- Custom rule plugins
- Runtime data validation (that's Soda's job)
- GUI

---

## Tech Stack Recommendation

**Python** — pip-installable, familiar to data teams, rich ecosystem.

- `pydantic` for schema modelling and validation logic
- `click` or `typer` for the CLI interface
- `rich` for beautiful terminal output
- `pytest` for test suite (shows engineering discipline)
- `PyYAML` / `jsonschema` for parsing

Installable via: `pip install datacontract-lint`

---

## The Schema to Validate Against

You'd want to support the [Data Contract Specification](https://datacontract.com/) (the de facto community standard from Jochen Christ et al.) — it gives you credibility and a real-world target. Your linter validates that a contract file conforms to that spec *plus* applies opinionated quality rules on top.

---

## Commands

```bash
# Lint a single file
dclint validate contracts/orders.yaml

# Lint a directory
dclint validate contracts/

# Output JSON for CI
dclint validate contracts/ --format json

# Show a summary only
dclint validate contracts/ --summary
```

---

## Where the PM Portfolio Value Lives

This is critical — **the code is table stakes, the thinking is the portfolio.**

1. **README as a mini-PRD** — problem statement, who it's for, design decisions (why validate-before-runtime vs runtime, why Python, why this spec), what's out of scope and why.

2. **A `DECISIONS.md`** — document 3-4 explicit trade-offs: e.g. *"We chose to warn rather than error on missing `owner` field because adoption matters more than purity in v1."* That's PM thinking made visible.

3. **A public roadmap** (GitHub Issues or a simple `ROADMAP.md`) — shows you think in releases, not just features.

4. **A blog post or LinkedIn write-up** — frame it as: *"I built this because I kept seeing data teams skip contracts because the tooling friction was too high."* Ties it to a real insight.

---

## Competitive Differentiation to Call Out

- **Soda** validates data, not contracts. Different layer.
- **Great Expectations** is runtime, not pre-commit.
- **datacontract-cli** (the official one) does exist — so you'd want to position yours as opinionated/lightweight or as a learning exercise you'd honestly disclose. Worth checking its current feature gap before committing.

---

Want me to: (a) draft the README/PRD structure, (b) sketch the Python project scaffold, or (c) check what the official `datacontract-cli` already covers so you know where the gap actually is?
