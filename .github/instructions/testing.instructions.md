---
applyTo: "src/test/java/**/*.java"
---
# Testing rules

- Unit-test domain and use cases without Spring; mock output ports when appropriate.
- Cover success, failure, boundary conditions and regressions; assert observable behavior.
- Test adapter contracts with integration tests when applicable; use isolated test dependencies.
- Keep ArchUnit boundaries enforced. Never weaken a test to accommodate broken behavior.
- Use *Test for Surefire and *IT for Failsafe only if configured; inspect pom.xml and confirm execution.
