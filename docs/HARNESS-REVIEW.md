# Harness review

Review scope: the local working tree, including untracked overlay and evaluation files. The checks below used temporary projects and the locally available tools. They did not change the user's installation.

## Phase checklist

| Phase | Result in the repository | Evidence or remaining boundary |
| --- | --- | --- |
| 1. Inventory | Reviewed global instructions, supported template layers, role files, config fragment, installer, staging, tests and documentation. | Existing project guidance and entry points were retained. Stale inventory counts, source-only routing ambiguity and links to missing recovery/evaluation guides required correction. |
| 2. Skills | DevOps diagnosis and cross-service review live globally. Data-pipeline, experiment and retrieval workflows live in the ML overlay. Session review has a single shared web source. | An actual defect with regression coverage goes to `fix-bug`; tests after an existing repair go to `write-tests`. Existing-result audits retain `ml-evaluation-check`; new experiments use `ml-experiment-workflow`. A general static security review remains available for other controls. |
| 3. Documentation | Shared domain, development, troubleshooting and ADR templates are composed at staging. ML adds dataset, experiment, model and RAG records. | Each project instruction file routes by task. Adoption draws facts from the target project's source, commands and tests. |
| 4. Roles | Eight global roles cover implementation, design and review. ML has an implementation role and an evaluation auditor. The monorepo has a boundary auditor. | Role TOML and names passed structural checks. Read-only role instructions express scope; sandbox and approval restrictions come from the parent session. Client-side role selection was not exercised. [Codex subagents](https://developers.openai.com/codex/subagents) |
| 5. Templates | Reviewed the existing eight stacks and added Elysia using shared docs and web auth. | Verified source-to-staged file hashes, dry-run, refusal to overwrite, optional web auth and staged local links. |
| 6. Infrastructure | Three-way sync, conflict preservation, verified backups, run receipts, rollback, dynamic catalog tests and a Windows CI workflow are present. | PowerShell syntax and workflow structure checked. The current installer, rollback suite and remote CI were not run during this no-installer review. [Sync](SYNC.md) · [Validation](VALIDATION.md) |
| 7. Evaluation | Eleven synthetic cases provide prompts, input files, expected behavior, acceptance criteria and disqualifiers. A preparer separates the task from the rubric and a comparator checks matched controls. | All fixtures materialized. Four starting unit suites and scorer mechanics were exercised. These checks do not score agent behavior. [Evaluation procedure](../evals/README.md) |
| 8. Compatibility and handoff | The local CLI discovered all 20 distinct harness skills across nine temporary project catalogs. It accepted the agent-limit options passed on the command line. | Tested CLI: 0.174.0-alpha.17, local stdio. Installation in a live profile, native automatic skill selection and a matched-version behavioral benchmark remain separate checks. The existing concurrency key is a documented compatibility alias. [Config reference](https://developers.openai.com/codex/config-reference) · [Skills](https://developers.openai.com/codex/skills) |

## Stack coverage and ownership

The common adoption pages answer where to start, how to run a local check, which domain invariant applies and how to record a decision. The stack guides identify the implementation, failure and test boundaries. Apply identity, persistence, caching, job and deployment requirements when the target owns those concerns.

| Template | Engineering and operational evidence to collect |
| --- | --- |
| [Base](../templates/base/AGENTS.md) | Module and state ownership, input contracts, retries, transactions, cache validity, operational signals and unit/adapter/entry-point tests. |
| [Next.js](../templates/nextjs/AGENTS.md) | Component extraction and file placement, rendering boundaries, accessible form state, server authorization, cache freshness, bundle cost and the built route. |
| [NestJS](../templates/nestjs/AGENTS.md) | Module exports and provider scope, DTO validation, guards and filters, transaction handles, queue redelivery, HTTP wiring and readiness. |
| [Express](../templates/express/AGENTS.md) | Mount order, error middleware, session continuity, cache headers, streams, adapter-backed tests and listener shutdown. |
| [Go](../templates/go/AGENTS.md) | Package APIs and typed errors, contexts, goroutine shutdown, resource ownership, database transactions, package tests and tagged builds. |
| [Python](../templates/python/AGENTS.md) | Entry-point packaging, typed data, async cancellation, transactions, bounded batch work, profiling, cache invalidation and installed-artifact checks. |
| [ML/AI](../templates/ml-ai/AGENTS.md) | Data quality and split provenance, experiment controls, artifact compatibility, inference validation, compute limits, telemetry and release criteria. |
| [Full-stack monorepo](../templates/fullstack-monorepo/AGENTS.md) | Folder and dependency ownership, typed contracts, producer/consumer compatibility, transitive checks, migration order and separate release signals. |
| [Elysia](../templates/elysia/AGENTS.md) | Plugin composition and hook scope, route schemas, identity, transaction and delivery boundaries, cache ownership, telemetry, composed requests and adapter-level deployment tests. |

Keep a new global role or dedicated stack skill only when an assignment has a distinct owner or repeatable decision process. Elysia reuses the shared session skill. ML-specific optimization stays with the project engineer, and independent evidence review stays with the auditor. This preserves focused skill selection and keeps stack detail out of global instructions.

## Review gates

Inspect the worktree diff and the untracked files together. A local native catalog check verifies skill paths and names. A blind four-prompt Thai catalog-choice trial selected the intended workflows for bug repair, tests only, feature work with tests, and review only. It supplied the catalog explicitly. A native turn that selects a skill on its own, a forced workflow execution and a scored baseline comparison answer different questions. Record the observation method for any later result.

Before releasing an installer revision, run both transaction fixtures on disposable roots when installer execution is authorized and inspect the platform CI result. Approve a commit, push or personal installation separately after review.
