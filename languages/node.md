## Node.js

- Use a supported Node.js LTS release unless project requirements dictate otherwise.
- Use the project's established package manager. Do not mix package managers or lock file formats.
- Prefer TypeScript for new application projects unless JavaScript is explicitly agreed.
- Enable strict type checking for TypeScript projects.
- Use established test frameworks appropriate to the project, such as the Node.js test runner or Vitest.
- Follow consistent test file placement and naming conventions.
- Include applicable linting, formatting and type checking in verification.
- Handle asynchronous errors explicitly. Do not silently discard rejected promises or exceptions.
- Avoid introducing dependencies for functionality adequately provided by the Node.js standard library.
