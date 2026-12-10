---
name: devops-debugging
description: "Diagnose Docker, Compose, GitHub Actions, build, startup and deployment failures from repository configuration and available diagnostics."
---

# DevOps debugging

Use this when a build, job, container or release behaves differently across environments. Work from checked-in definitions, supplied redacted logs and permitted local checks. Start with the first failing stage and its last known good counterpart.

## Workflow

1. Identify the revision, runner/image, target architecture, runtime version, command, working directory, exit status and earliest actionable error. A final readiness timeout can follow a much earlier process exit. Mark information supplied by the user separately from local observations.
2. Follow the artifact from source through dependency resolution, build, packaging, startup and readiness. Stop at the first stage where inputs or output diverge. Inspect only the evidence for that stage.
3. Select the relevant comparison.

   | Symptom | Evidence that can distinguish causes |
   | --- | --- |
   | Works on host, fails in Docker or Compose | Build context and ignored files, selected stage, image entry point, runtime user, mount hiding an image path, service name/port and readiness of dependencies. |
   | Works locally, fails in GitHub Actions | Event, job dependencies, matrix, runner OS/shell, checkout revision, working directory, lockfile, cache key and artifact transfer between jobs. |
   | Builds, fails at runtime or release | Compare build-time and runtime config key names and precedence, runtime/ABI compatibility, packaged assets, listening address and startup versus readiness checks. |
   | Process stalls, restarts or cannot write | Distinguish process exit, memory limit, disk/inode exhaustion, filesystem ownership and volume mapping using available counters, exit information and a disposable path. |

4. Rank plausible explanations and choose a local check whose alternative outcomes distinguish them. Avoid printing expanded Compose environments, credential values or private logs. Keep remote workflow runs, production restarts, volume deletion and deployment outside diagnostic work.

## Verification and output

Return the failing stage, evidence and confidence, the smallest correction or diagnostic, and its expected observation. If a fix is in scope, repeat the failed command or its faithful isolated equivalent with the same settings. State whether the real runner, host or release environment was exercised. Record a recurring issue in the project's troubleshooting guide when documentation is requested.
