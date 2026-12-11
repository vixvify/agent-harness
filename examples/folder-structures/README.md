# Folder structure examples

Use these examples when choosing a layout for a new project or discussing a deliberate reorganization. When extending an existing project, follow its actual neighboring modules and document the adopted paths in its architecture guide.

| Example | When to use it |
| --- | --- |
| [base-01](base/base-01.md) | A small executable with a domain operation and an I/O adapter |
| [nextjs-01](nextjs/nextjs-01.md) | Bangmod Guesser-style feature ownership with an external backend called through HTTP repositories |
| [nextjs-02](nextjs/nextjs-02.md) | Glory Portal-style routing, components and hooks with separate core and infrastructure layers |
| [fullstack-monorepo-01](fullstack-monorepo/fullstack-monorepo-01.md) | The pinned Bangmod Guesser directory snapshot, with UI, API and database code in one Next.js application |
| [elysia-01](elysia/elysia-01.md) | Glory Core Service-style feature modules, repository contracts and central router composition |
| [nestjs-01](nestjs/nestjs-01.md) | Feature modules wired through Nest providers |
| [express-01](express/express-01.md) | Feature routers, testable app construction and a separate listener |
| [go-01](go/go-01.md) | A Go binary with internal domain and adapter packages |
| [python-01](python/python-01.md) | An installable Python package with a CLI |
| [ml-ai-01](ml-ai/ml-ai-01.md) | Training, evaluation and inference sharing a versioned transformation |

## Adding a variant

Use `<stack>/<stack>-NN.md` and the next unused number for that stack. Keep existing IDs stable. State whether the example is a suggested layout, a reference slice, an adaptation or a complete directory snapshot. For a reference, record the revision and identify any intentional changes. Link the new page here. These pages stay in the harness catalog when project overlays are staged.
