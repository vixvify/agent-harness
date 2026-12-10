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

## Package graph and build ownership

- Declare every runtime import in the package that ships it. Verify an isolated package build or packed artifact when changing dependencies. A hoisted development dependency can hide a missing production dependency.
- Keep browser, server, test and build-time entry points distinct. Inspect transitive exports as well as direct imports. A barrel exporting a server adapter can pull server-only dependencies into a client build.
- Preserve supported import paths during a package split. Identify external consumers before removing exports and use the declared public entry points when testing package resolution.
- Treat cycles as ownership questions. Move a stable contract to the layer that owns it or invert the dependency at a consumer interface. Avoid moving unrelated implementations into a catch-all shared package.
- Include compiler settings, generator versions, environment-dependent build inputs and shared schema files in task cache keys when they affect outputs. Compare a cached build with a clean build after changing task configuration.
- Keep generated output reproducible from one source. Identify the generator, its pinned inputs, output location and publishing owner. Regenerate in the same environment used by CI and inspect the generated diff.

## Public contracts across versions

- At a network or queue boundary, validate the runtime payload even when producer and consumer import the same types. Deployed versions move independently and stored messages can outlive a release.
- Define omission, null and default semantics per field. Preserve values supplied by older producers. A new optional field with a meaningful default should be tested with an actual old-shaped payload.
- Decide how clients handle an unfamiliar enum value or event version. Preserve safe behavior and a visible diagnostic when strict rejection is part of the contract.
- Keep sorting, pagination and units explicit across server, generated client and UI. Check large identifiers, decimal values, local dates and timestamps for serialization loss.
- Version breaking event shapes or introduce a compatible transition. Define how delayed, duplicate and out-of-order messages are handled using durable identity or a monotonic version when required.
- Keep a stable external error code and sufficient recovery information. Trace how an error maps from database or service to client behavior, including whether it is safe to retry the operation.

## Coordinated state, migration and release

- Give each persistent object a migration owner. Identify jobs, scripts and reporting consumers that bypass the public API. Include them in compatibility checks before changing a column or constraint.
- Expand the schema, deploy compatible code, backfill in bounded batches, verify completeness and then remove the obsolete path. Record the first irreversible step and which old binaries remain safe at each stage.
- For concurrent edits, propagate a version or precondition through the public contract when lost updates matter. Render a recoverable conflict to the user and preserve unsaved input as appropriate.
- Use a durable handoff when a commit must produce an event. Record when the event becomes visible, how delivery is retried and what consumer-side check prevents duplicate business effects.
- Treat feature flags as release contracts. Specify the owner, default and behavior for each state in old and new versions. Identify when the flag and obsolete code path can be removed.
- Keep package release order independent where compatibility permits. For coupled deployments, identify which metric, migration count or consumer signal allows the next step and who can roll it back.

## CI, diagnostics and developer workflow

- Compute affected packages from changed paths, workspace edges and runtime consumers. Include project references and generated clients. A root lockfile or shared build plugin can invalidate a narrow package selection.
- Add a check at the seam the user crosses. Frontend typechecking alone cannot show that server serialization, permissions, routing and the generated client's expectations agree.
- Keep fixtures owned by the contract they represent. Store representative old versions for compatibility tests and make regeneration a deliberate reviewed action.
- Namespace ephemeral resources by run or worker. Concurrent package suites sharing one database schema, port or snapshot directory must isolate state or coordinate ownership explicitly.
- Carry correlation identifiers across service and job boundaries. Record service/package revision with failures and keep private request content out of shared logs. Use bounded dimensions for latency and error metrics.
- Scope a dependency change and its lockfile churn to the affected graph. Check bundled output or startup when introducing a dependency to a shared package used by browser and Node targets.

| Change to review | Acceptance evidence |
| --- | --- |
| An API emits a new enum case | An old client processes a fixture from the new server using its documented fallback, and the new client still reads an older response. |
| A database field is made required | An old worker can run during expansion, the backfill can resume after interruption and the constraint is applied only after no missing rows remain. |
| A package moves a public export | A downstream production build imports through the supported entry point from the packed artifact. CI selects the consumer even if its source did not change. |

## TypeScript contracts and shared UI

- Export narrow data contracts and use type-only imports where a consumer needs no runtime implementation. Verify emitted code and the actual package exports when node and browser builds resolve them differently.
- For independently released clients, decode unfamiliar input once at the adapter. Inside the package use a discriminated union of supported cases. Avoid casts through `unknown` to force a newer shape into older data.
- Keep generated and hand-maintained types visibly separate. A generated optional field must be narrowed where the caller needs it. Fix incorrect optionality at the schema owner and regenerate dependents.
- Keep product-specific UI composition near its feature. Promote components to a shared package when separate consumers need the same interaction, accessibility and styling contract. Check both keyboard behavior and bundle dependencies when promoting a primitive.
- Apply lint and typecheck to exports, examples or consumer fixtures that exercise a package's supported API. Internal compilation alone can pass while published declarations reference a private alias.

## Checks

Format and lint with the affected package configuration. In TypeScript workspaces, inspect both implicit-any compiler checks and the linter's explicit-any rule. Build or typecheck downstream consumers of changed exports, regenerate derived clients with the established command, and verify a real producer/consumer boundary. Include runtime-only consumers such as jobs even if the package graph omits them.
