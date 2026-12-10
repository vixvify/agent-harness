---
name: create-pr
description: "Prepare a pull request title, description and verification summary from the intended branch comparison."
---

# Create PR

Identify the target repository, base and head. Inspect status, commits and the merge-base diff. Separate local uncommitted work from changes already present on the branch. If a needed change exists only locally, say so before describing what reviewers will receive.

Write the title around the observable change. In the body, explain why it is needed, how the affected path behaves, and any compatibility, deployment order or irreversible migration that matters to reviewers. Include the exact checks run and their results. Treat skipped checks and pending CI as separate states.

Cross-check the draft against the final diff. Exclude unrelated working-tree files, private diagnostics and unsupported claims. Keep the draft in chat or the requested local artifact for a preparation-only task.

When explicitly authorized to publish, use the specified target, verify the head contains the intended commits and check for an existing PR for that branch before creating another. Default to a draft PR unless the user requests ready-for-review. Report its URL after confirmation from the service.
