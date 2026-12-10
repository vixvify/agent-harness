# Next.js coding standards

## Types and component contracts

- In TypeScript application code, do not introduce explicit `any`, including `as any` and `Promise<any>`. Infer local types where clear. Name public prop, action and response shapes when callers depend on them.
- Receive external JSON as `unknown`, then narrow it with a guard or the project's runtime schema. A type assertion alone leaves malformed data unchecked. Reuse the validated shape across the server/client boundary and send only fields the browser needs.
- Group UI code around a route or feature. Give components names that describe their purpose. Keep domain decisions in a shared owner and separate formatting for display from canonical values.

## When to split a component

Start with the user interaction and its state owner. Extract a component when the new boundary gives a part of the UI a clear contract, lifetime, rendering environment or reuse case. Apply these decisions to existing code as well as new pages.

| What you observe | Where to draw the boundary |
| --- | --- |
| A route reads authorized data, handles a missing record and also owns the form draft | Keep loading, access and missing-record behavior at the route/server boundary. Give the editable form its own component with the minimum initial values and a save contract. |
| Opening a dialog adds keyboard handling, focus restoration and pending state to its parent | Give the dialog ownership of its interaction lifecycle. Keep the final business operation with the parent or server action that owns it. |
| Two forms need the same labeled input, error association and focus behavior | First look for an existing design-system control. Extract a shared field when both callers can use the same semantics and props. |
| Similar markup has different permissions, actions or loading behavior | Keep feature-specific wrappers close to their callers. Share a small visual primitive if that is the actual common behavior. |
| A short block is meaningful only in its parent and extraction would pass most of the parent's locals through props | Keep the JSX together until a distinct responsibility emerges. File length alone cannot identify a useful boundary. |

- Keep a component used by one route beside that route, following the existing folder convention. Promote it into the feature when sibling routes reuse the contract. Move it into a shared UI package when independent features can use it without domain imports.
- Keep a single owner for coordinated state. Sibling filters that update the same URL should share one update contract. A field that only shows or hides its own help text can own that state locally.
- Prefer children or named slots for composition when callers supply different content. If adding another boolean prop creates combinations with no sensible UI, split variants or use a discriminated prop type.
- Use a custom hook for reusable stateful behavior, a plain function for a pure transformation, and a component for a rendering or interaction boundary. A hook extracted from a form can still be private to that feature.
- Keep component tests at the boundary whose behavior matters. Test a shared field's label/error association once, then test the composed form's submission and navigation with its real field wiring. Reorganizing internal JSX should leave those assertions intact.

**Worked example — profile editing.** In an App Router project, the route page can load the authorized profile and handle a missing record. A read-only summary can render on the server. A client `ProfileForm` receives editable initial values and owns draft, field errors and pending state. The save action independently authorizes and validates the write. Keep the nickname input inside the form until it has a distinct interaction or shared contract. Verify that an invalid save preserves the draft and a successful save appears in the summary after navigating back.

## Rendering and interaction

- Follow the installed router's conventions. Keep database clients, secrets and privileged reads on the server. In App Router, place the client boundary close to the interaction that needs browser APIs, effects or local state.
- Choose one owner for each piece of state. Derive values from props or current state when possible. Clean up subscriptions and pending effects when the component or input changes. Prevent an older response from replacing newer results.
- Use native controls, associated labels and keyboard-operable interactions. Preserve focus after dialogs and show validation at the affected field. Use the project's locale and message conventions for visible text, dates and numbers.
- Define loading, empty, denied and failed states according to what the user can do next. Guard repeat submissions in the UI and enforce write consistency on the server. Reauthorize server actions and route handlers at the operation itself.
- Match cache scope and invalidation to the data owner. A shared page may cache a public catalog while a personalized saved flag depends on the current user. Check both initial render and navigation after a mutation.

## Props, events and rendering

- Represent mutually exclusive modes as a discriminated union when several flags allow impossible combinations. A submit result can be idle, pending, failed with an error or successful with a receipt.
- Give callbacks names that convey their argument and intent. Keep a component's public props independent of an entire database row. Pass the smallest serializable projection that supports the view.
- Keep rendering free of mutations and subscriptions. Perform user-triggered writes in the event handler or action. An effect that also sends the write on mount makes remounting change server state.
- Key editable rows by stable entity identity. If changing to another entity should reset a draft, make that identity transition explicit. Test a reorder with one row being edited. [React state identity](https://react.dev/learn/preserving-and-resetting-state)
- Keep server output and the first client render consistent. Dates formatted using a browser zone, random values or viewport-only branches need an explicit rendering strategy. Check hydration with representative locale and timezone settings.

## Navigation, forms and state transitions

- Keep shareable filters, pagination and sorting in the URL where the product expects reload, back and forward to preserve them. Parse missing and invalid values consistently on direct entry and client navigation.
- Track which response belongs to the active route or search term. In a typeahead, a slow response for the previous term must not overwrite the current result. Test with deliberately reordered local promises.
- Keep drafts when validation or a transient request fails. Clear the form or navigate only after its owning operation confirms success. Tie field messages to their inputs and announce submission outcomes accessibly.
- For optimistic changes, define rollback and reconciliation. Two in-flight edits require an ordering or version rule so a failed earlier request cannot undo a later success.
- Handle deep links and refreshes through the same permission and not-found policy as in-app navigation. A disabled link or hidden control gives no protection to the corresponding server operation.
- Use stable message keys and the project's interpolation/pluralization mechanism. Test long translations, empty labels and narrow viewports. Offer a textual cue for statuses conveyed through color.

## Data fetching, rendering cost and assets

- Place the fetch at the closest layer that can safely own the data and its credentials. Avoid fetching the same record in both a server render and a client mount unless the second request serves a defined freshness requirement.
- Start independent reads together when safe. Keep dependent reads ordered and bound fan-out for large collections. Inspect the number of upstream calls as the fixture grows.
- Decide which part of a page may fail independently. Isolate a secondary widget when the primary page remains usable and give the failed region a retry path that preserves user input elsewhere.
- Size images and embedded media to reserve layout space. Provide meaningful alternative text for informative images and an empty alternative for purely decorative images. Verify the view with slow loading and keyboard navigation.
- Check client bundle impact before importing a server-oriented library or large optional editor into a shared layout. Measure the production build for the affected route and load the feature on demand when that improves the observed path.

## Actions, cache ownership and release

- Treat route params, form fields, search params and uploaded metadata as untrusted. Validate shape, limits and record ownership at the server entry. Derive actor identity from the authenticated request rather than a submitted user ID.
- Use an allowlist when mapping editable fields into a write. Specify whether omitted and empty fields mean preserve, clear or reject. Return only the data needed to reconcile the UI.
- Await a durable write before invalidating derived reads. Identify list, detail and aggregate views affected by the mutation. Keep unaffected users' views isolated when building cache keys or invalidation tags.
- Check public environment variables and build-time configuration against the deployment plan. A value embedded in a browser bundle travels with the artifact. Keep server-only configuration behind the server boundary.
- Match host capabilities to the route's runtime and rendering mode. For changes to pre-rendering, URL rewriting or cache invalidation, verify a direct request and a subsequent navigation against a local production build when available.

| Change to review | Acceptance evidence |
| --- | --- |
| An optimistic rename appears on both list and detail screens | Simulate a rejected first save followed by a successful second save. Verify the final name after navigating back and reloading. |
| Search results use URL filters | Load a filtered URL directly, change a filter and press Back. Check the field, visible results and URL together. |
| A button opens a confirmation dialog | Open, act and dismiss using the keyboard. Check focus placement on entry and its destination after the dialog closes. |

## TypeScript in everyday UI code

- Narrow caught errors from `unknown` at the presentation boundary. Keep a machine-readable error code for UI decisions and localize the message separately.
- Type component events from the control or component contract. Avoid a cast from a broadly typed target when the handler can read from its typed current target.
- Use nullish defaults where zero, false or an empty string is meaningful. Validate route or search values before indexing a lookup or using a non-null assertion.
- Handle every member of a known local union when rendering states. For a versioned response, validate unknown variants at the decoder first and route them to the product's fallback behavior.
- When an external package has incomplete types, adapt its result once at the boundary. A double assertion or a lint suppression spread across components hides where the contract was established.

## Checks

Run the repository's scoped lint, typecheck and route/UI tests. In TypeScript projects using typescript-eslint, `@typescript-eslint/no-explicit-any` checks written `any`. TypeScript's `noImplicitAny` catches inference gaps. Inspect the effective configs before claiming enforcement. Verify the changed route in the affected mode, including a stale or failed response when relevant.
