# Conventions
Inspect pom.xml for Java/Spring versions; do not upgrade without approval. Follow existing package and naming patterns.
- UserInputPort, UserUseCase, UserRepository, UserRepositoryImpl, JpaUserRepository, UserEntity, UserDTO, UserController.
- Use records for simple DTOs; use appropriate domain types for invariants.
- Use constructor injection and final dependencies. Keep methods focused and names descriptive.
- Reuse existing validation, error codes, pagination and logging conventions. Do not leak persistence or sensitive data in API responses.
- SQL migrations are append-only after application; database constraints protect invariants under concurrency.
- Prefer focused tests before full verification. Keep build output compact but retain failure diagnostics.
- Justify new dependencies, files and architecture deviations in PRs.
