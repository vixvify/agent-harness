# python-01 — Installable package with a CLI

Suggested layout for a new project. Adapt the names and entry points to the actual build and runtime.

```text
pyproject.toml
src/
  orders/
    __init__.py
    cli.py
    pricing.py
    storage.py
tests/
  test_pricing.py
  test_cli.py
```

Keep command parsing and exit status in cli.py, pricing rules in pricing.py, and file or database operations in storage.py. Resolve the console entry point from the project’s actual packaging metadata. Test a pure rule directly, then exercise the installed CLI from outside the source tree when changing package discovery or bundled resources.
