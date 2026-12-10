# Repository guide
Java/Spring Boot, Maven Wrapper, pragmatic hexagonal architecture. No CQRS or DAO.
- `domain`: business models, invariants, events, exceptions; pure Java.
- `application`: DTOs, input/output ports, use cases; pure Java.
- `adapter/in`: REST, consumers, schedulers; invoke input ports.
- `adapter/out`: repository implementations, JPA entities/repositories, external clients and publishers.
- `infrastructure`: shared configuration, security, observability; register use cases in `config/UseCaseConfig.java`.

## Workflow
- Inspect git status and preserve existing changes. Locate the closest implementation and tests before editing.
- Load only the relevant skill from `.agents/skills/`. Consult `docs/architecture.md` or `docs/conventions.md` when needed.
- Prefer existing cohesive files, grouped DTO records and constructor injection. Justify new production files. Do not sacrifice correctness or cohesion for file count.
- Run focused tests first, then `bash scripts/verify.sh`. Report actual results and blockers.
- Do not bypass tests, alter unrelated files, expose secrets, deploy, push or merge unless explicitly authorized.
- Finish with summary, changed files, test evidence and remaining risks.
