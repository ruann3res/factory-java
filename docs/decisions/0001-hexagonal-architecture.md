# ADR 0001: Pragmatic hexagonal architecture
Status: proposed template baseline; confirm with team.
Context: mandatory application and adapter in/out boundaries; AI-first development with minimal context fragmentation.
Decision: keep domain/application pure Java; place specific persistence and integration implementation inside adapter/out; shared technical resources in infrastructure; explicit UseCaseConfig; cohesive DTO/use-case grouping; no CQRS or DAO.
Consequences: explicit ports and entity mapping incur some boilerplate but isolate business logic. Avoid redundant entrypoint and infrastructure/persistence packages. Enforce boundaries through architecture tests and review.
