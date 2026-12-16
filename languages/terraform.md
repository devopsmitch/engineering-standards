## Terraform

- Follow established Terraform project conventions, separating reusable modules from environment-specific root configurations.
- Organise infrastructure into logical deployment and state boundaries based on lifecycle, ownership, environment and blast radius.
- Prefer reusable, focused modules with clearly defined inputs, outputs and responsibilities.
- Evaluate mature, well-maintained community or vendor-provided modules before implementing equivalent functionality.
- Avoid excessive abstraction, deeply nested modules and generic wrappers that provide no meaningful engineering benefit.
- Use Terragrunt where adopted by the project to reduce configuration duplication and manage shared backend, provider and environment configuration.
- Define explicit Terraform and provider version constraints. Pin external module versions or immutable source references.
- Commit `.terraform.lock.hcl` for independently deployable root configurations. Do not commit provider binaries, local Terraform caches, state files or generated plan files.
- Define explicit variable types, descriptions and appropriate validation rules. Avoid using `any` where a meaningful type can be defined.
- Use locals for derived values and shared expressions, rather than as an unnecessary layer of indirection.
- Prefer stable, meaningful `for_each` keys over positional `count` indexes when managing independently identifiable resources.
- Prefer declarative resource management over provisioners, imperative scripts or external execution mechanisms.
- Use implicit resource dependencies through attribute references wherever possible. Use explicit `depends_on` only where necessary.
- Use data sources and module outputs to discover or reference existing infrastructure rather than hardcoding resource identifiers.
- Follow established resource naming, tagging and labelling conventions.
- Use remote state with encryption, appropriate access controls, state locking where supported and suitable recovery mechanisms.
- Treat Terraform state and plan files as sensitive artefacts. Marking a variable or output as sensitive does not prevent its value from being stored in state.
- Use the provider's standard credential resolution mechanisms. Never embed credentials in provider configuration, backend configuration or variable files.
- Apply least privilege, secure defaults and minimum network exposure when defining infrastructure.
- Use `moved` blocks when refactoring resource addresses to preserve existing infrastructure and avoid unnecessary destruction and recreation.
- Do not use lifecycle rules such as `ignore_changes` to conceal configuration drift or suppress unexplained plan differences. Lifecycle exceptions must have a documented engineering justification.
- Consider deletion protection and `prevent_destroy` for critical resources where appropriate.
- Include `terraform fmt -check`, `terraform validate`, TFLint and appropriate infrastructure security scanning in local and CI verification.
- Use `terraform test` or an equivalent testing framework for reusable modules and critical infrastructure logic. Agent-executed tests must use mocked providers or plan-only operations and must not provision, modify or destroy real infrastructure.
- Confirm the target environment, backend, state, workspace where applicable, and provider account before generating infrastructure plans.
- Review Terraform plans for unexpected changes, resource replacements, destructive operations, security regressions and cost implications.
- Investigate unexpected plan differences rather than modifying configuration or state simply to suppress them.
- Do not bypass infrastructure verification or security checks to achieve a successful deployment.

### Execution Boundaries

- Agents may execute non-mutating Terraform operations, including formatting, validation, static analysis, planning and read-only inspection of infrastructure and state.
- Agents must never execute `terraform apply` or `terraform destroy`, regardless of environment, scope, perceived risk or explicit approval. These operations are exclusively the responsibility of the human operator.
- Agents must never execute operations that modify Terraform state, including resource imports, state removal, state moves, state pushes, refresh operations that persist state changes or force-unlocking state.
- These restrictions apply equally to Terraform, Terragrunt, OpenTofu, Makefile targets, wrapper scripts, CI/CD workflows, remote execution platforms and any other mechanism capable of performing equivalent operations.
- Do not circumvent execution restrictions by invoking provider APIs, cloud CLIs or alternative automation tools to perform the same infrastructure changes.
- Agents may prepare and review execution plans, recommend commands and provide the operator with clear execution instructions, including expected outcomes, risks and recovery considerations.
- Following manual execution by the operator, agents may perform non-mutating verification and investigate reported failures.
- Approval of an implementation plan authorises development and verification of infrastructure code only. It never authorises the agent to execute infrastructure changes.

Infrastructure execution is an operator-only responsibility. The agent's role ends at preparing, validating and explaining the proposed changes, and resumes with non-mutating verification following manual execution.
