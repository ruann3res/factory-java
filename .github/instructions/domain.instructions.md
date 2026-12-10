---
applyTo: "src/main/java/**/domain/**/*.java"
---
# Domain rules

- Pure Java only; no imports from application, adapters, infrastructure, Spring or JPA.
- Enforce invariants in constructors/factories and domain operations.
- Prefer immutable models where suitable; group related events and exceptions when cohesive.
- Never include transport status codes, credentials or persistence metadata.
