# Next.js coding standards

## Types and component contracts

- In TypeScript application code, do not introduce explicit `any`, including `as any` and `Promise<any>`. Infer local types where clear. Name public prop, action and response shapes when callers depend on them.
- Receive external JSON as `unknown`, then narrow it with a guard or the project's runtime schema. A type assertion alone leaves malformed data unchecked. Reuse the validated shape across the server/client boundary and send only fields the browser needs.
- Group UI code around a route or feature. Give components names that describe their purpose. Keep domain decisions in a shared owner and separate formatting for display from canonical values.

## Rendering and interaction

- Follow the installed router's conventions. Keep database clients, secrets and privileged reads on the server. In App Router, place the client boundary close to the interaction that needs browser APIs, effects or local state.
- Choose one owner for each piece of state. Derive values from props or current state when possible. Clean up subscriptions and pending effects when the component or input changes. Prevent an older response from replacing newer results.
- Use native controls, associated labels and keyboard-operable interactions. Preserve focus after dialogs and show validation at the affected field. Use the project's locale and message conventions for visible text, dates and numbers.
- Define loading, empty, denied and failed states according to what the user can do next. Guard repeat submissions in the UI and enforce write consistency on the server. Reauthorize server actions and route handlers at the operation itself.
- Match cache scope and invalidation to the data owner. A shared page may cache a public catalog while a personalized saved flag depends on the current user. Check both initial render and navigation after a mutation.

## Checks

Run the repository's scoped lint, typecheck and route/UI tests. In TypeScript projects using typescript-eslint, `@typescript-eslint/no-explicit-any` checks written `any`. TypeScript's `noImplicitAny` catches inference gaps. Inspect the effective configs before claiming enforcement. Verify the changed route in the affected mode, including a stale or failed response when relevant.
