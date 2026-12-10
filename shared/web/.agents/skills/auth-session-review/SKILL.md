---
name: auth-session-review
description: "Review implemented web sign-in and session state transitions, including identity verification, expiry, revocation and authorization after account changes."
---

# Authentication and session review

Use for a changed sign-in, verification or session lifecycle. Review only mechanisms the application actually implements. Work from authorized source, configuration key names and ordinary allow/deny tests using synthetic identities.

## Workflow

1. Map states such as guest, verification pending, authenticated, step-up required, expired, revoked or suspended. For each relevant transition, identify the actor, authoritative store, expiry clock, permitted action and enforcement point. Trace both authentication and the subsequent resource authorization decision.
2. Inspect the active sign-in branches. For OAuth, locate provider binding, callback correlation and code-exchange controls appropriate to the configured flow. For OTP, email verification or MFA, identify purpose and account binding, expiry, single use, attempt/rate limits and the point a session gains permissions.
3. Trace session creation, rotation, refresh, expiry, logout and revocation through storage and lookup. Check cookie lifetime, scope and transport flags in the actual deployment configuration. For cookie-authenticated writes, identify the configured CSRF defense and its coverage.
4. Walk ordinary account changes across tabs and devices. Determine whether logout affects one session or every session, what happens to an already-open tab, and when a suspension or permission change takes effect at the protected operation. Document any cache or token validity window.

## Verification and output

Build a small transition matrix for the changed behavior. Include expected actor state, operation, decision, durable session effect and source or test evidence. Prefer the existing fake clock and two independent fixture clients for expiry, current-device logout or all-device revocation. Check that a denied action leaves protected data unchanged and that stale UI state cannot grant access. Report confirmed control gaps, their scope, a defensive correction and any provider behavior outside local evidence. Keep credentials, token values, live accounts and live probes outside this review.
