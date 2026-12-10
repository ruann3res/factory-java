---
applyTo: "src/main/java/**/application/**/*.java"
---
# Application rules

- Use cases implement input ports and depend on output port interfaces, not adapters.
- Keep Spring, JPA, HTTP and broker types out of application.
- Group cohesive operations and DTO records; split when responsibilities diverge.
- Use constructor injection. Reuse existing ports before adding new ones.
- Define transaction needs explicitly; wire transaction boundaries externally.
- Use domain exceptions and models; never return JPA entities.
