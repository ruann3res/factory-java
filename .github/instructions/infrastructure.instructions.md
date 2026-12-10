---
applyTo: "src/main/java/**/infrastructure/**/*.java"
---
# Infrastructure rules

- Register use cases with constructor arguments in config/UseCaseConfig.java; do not add @Service to application.
- Keep shared security, observability and configuration here; integration-specific implementation stays in adapter/out.
- Externalize environment-specific values and secrets; never log sensitive payloads.
- Do not place business rules in configuration. Use explicit qualifiers when multiple port implementations exist.
