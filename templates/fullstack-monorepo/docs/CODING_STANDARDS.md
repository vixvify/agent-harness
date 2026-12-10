# Full-stack monorepo coding standards

## Package design and contracts

- Put each business rule in the package that owns the data or operation. Publish the smallest supported interface. Import another package through its declared exports and respect dependency direction. Keep browser packages free of server-only dependencies and credentials.
- Share code when consumers share semantics and a compatible release policy. Keep similarly named concepts separate when their ownership or lifecycle differs. Use explicit names for wire, persistence and presentation shapes when they differ.
- In TypeScript packages, do not introduce explicit `any` or `as any`. Type exported APIs and event payloads. Treat external or independently versioned inputs as `unknown` and validate them before use. Edit generated types at their schema or generator source.
- Use workspace dependencies and the existing lockfile. Scope scripts and dependencies to their owning package. Add a root dependency or rule only when it genuinely serves the workspace.

## Runtime boundaries and compatibility

- Keep service authorization at the operation owner. Validate identity and inputs at each relevant trust boundary. Give UI users accessible controls, visible error states and retry feedback. Protect repeated writes at the service as well as the UI.
- For schema, API or event changes, check old and new producers and consumers during a rolling release. Prefer compatible additions, backfill where necessary, and remove old fields only when known readers and writers have migrated.
- Group related writes within the owning transaction. Across services, define what happens after partial success and how a retried event is recognized. Preserve correlation identifiers through calls without logging credentials or private payloads.
- Keep failures meaningful across layers. Translate domain errors at the API boundary, document retryable outcomes, and avoid surfacing raw server diagnostics to clients. Bound expensive reads and measure the cross-service path when diagnosing performance.

## Checks

Format and lint with the affected package configuration. In TypeScript workspaces, inspect both implicit-any compiler checks and the linter's explicit-any rule. Build or typecheck downstream consumers of changed exports, regenerate derived clients with the established command, and verify a real producer/consumer boundary. Include runtime-only consumers such as jobs even if the package graph omits them.
