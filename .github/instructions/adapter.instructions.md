---
applyTo: "src/main/java/**/adapter/**/*.java"
---
# Adapter rules

- Inbound adapters call application input ports, not outbound adapters or JPA repositories.
- Outbound adapters implement application output ports.
- Keep JPA entities and JpaRepository interfaces in adapter/out/persistence; map to domain models.
- Keep external protocol payloads local when they differ from application DTOs.
- Configure timeouts and translate integration failures intentionally. Do not swallow exceptions.
- For critical database-plus-message operations use transactional outbox and idempotency; do not assume broker send is atomic with database writes.
