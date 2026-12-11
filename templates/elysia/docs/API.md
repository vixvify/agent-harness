# Elysia API contracts

Choose a real route. Resolve the final prefix, method, plugin-level schema and route-specific overrides from the composed app. Record the caller, request fields, coercions, permission owner and response shape per status. If a schema is shared with a generated client, cite the generation input and consumer.

Document one successful request, one invalid input and one expected domain rejection using synthetic fixtures. For a write, describe omission versus null, duplicate submission and the committed result. Check response headers, content type and filtered fields through the composed request path. Add pagination, streaming or cache semantics only if the route exposes them.
