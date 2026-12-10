# Architecture
Pragmatic hexagonal architecture; domain and application remain independent of Spring.

Dependency direction (source imports):
- domain -> domain and standard Java
- application -> application and domain
- adapter/in -> application input ports and DTOs (domain exceptions allowed)
- adapter/out -> application output ports and domain, technology libraries
- infrastructure/config -> components it wires
- no inbound-to-outbound adapter dependency; no core-to-adapter dependency

Runtime: Controller -> UserInputPort -> UserUseCase -> UserRepository -> UserRepositoryImpl -> JpaUserRepository -> PostgreSQL.
Messaging: UserUseCase -> EventPublisher -> RabbitEventPublisher -> broker. Consumers belong in adapter/in/messaging.
JPA entities and Spring Data repositories belong in adapter/out/persistence, not infrastructure/persistence. Infrastructure contains shared configuration, security and observability.
Register application use cases explicitly with @Bean in infrastructure/config/UseCaseConfig.java. Use constructor injection; avoid duplicate bean registration.
Keep DTO records grouped by context and cohesive operations in one use case. Extract classes when complexity, independent change or contracts justify it. Avoid CQRS, DAO and trivial wrappers.
For critical events, persist the outbox record and business change in one database transaction; relay with retry and idempotent consumers. Direct publication is not atomic.
Enforce boundaries with ArchUnit; test business logic without Spring.
