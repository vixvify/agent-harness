# Build and deployment

Read the real launcher, adapter declaration, lockfile and deployment workflow. Document whether the project ships source, compiled JavaScript, a binary or an image. Capture the required runtime, build-time and runtime configuration keys separately, plus any adapter-specific behavior such as streaming or shutdown.

Record how readiness accounts for required storage or queues, how work drains on termination and which artifact and schema versions can be restored together. Verify the built entry point in a local fixture and distinguish that result from a live rollout. Never infer Bun, a particular host or a database from the Elysia dependency alone.
