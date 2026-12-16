## Python

- Use a supported Python release appropriate to the project's dependencies and deployment environment.
- Use `pyproject.toml` for project metadata and tooling configuration.
- Use isolated virtual environments for development.
- Prefer `uv` for dependency and environment management in new projects unless another approach is agreed.
- Use type annotations for public interfaces and non-trivial application logic.
- Use pytest for automated testing, with tests under `tests/` unless established project conventions differ.
- Prefer parameterised tests where appropriate.
- Use Ruff for linting and formatting in new projects.
- Include appropriate static type checking where the project uses type annotations.
- Do not suppress exceptions or type-checking failures merely to make verification pass.
