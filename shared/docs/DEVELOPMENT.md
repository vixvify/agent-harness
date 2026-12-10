# Local development

Use the checked-in lockfile, runtime declaration, example environment file, startup code and CI to establish what a contributor actually needs. If the repository has an onboarding guide, merge the missing information there and point project instructions to it.

| Step | Working directory | Exact command or action | Prerequisite | Success signal |
| --- | --- | --- | --- | --- |
| Resolve runtime and install dependencies | | | | |
| Start required local services | | | | |
| Prepare disposable state, if used | | | | |
| Start the entry point and exercise one normal operation | | | | |
| Stop owned processes or reset the disposable fixture | | | | |

List required environment **key names**, who reads them, when they are read, and whether a safe local default exists. Identify services by dependency and readiness signal. Record the source for required versions and platform-specific differences. Mark a command as inspected or executed and include the observed result. Keep the full suite matrix in the project's testing guide.
