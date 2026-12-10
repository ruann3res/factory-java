---
name: create-integration
description: Add or change outbound HTTP, database, messaging, cache or storage integrations and inbound consumers.
---
# Create Integration

1. Identify contract, direction, failure semantics, security and existing integration patterns.
2. Define/reuse output port in application/port/out. Implement it in adapter/out; put protocol-specific code nearby. For inbound messages, call an input port from adapter/in.
3. Wire dependencies in infrastructure/config as needed; use existing framework clients without gratuitous wrappers.
4. Set bounded timeouts; retry only safe transient failures with limits. Consider idempotency, duplicates, DLQ, message schemas, confirms/returns and transactional outbox where relevant. Never log secrets.
5. Test use case without external services and adapter against a controlled dependency. Run verification and report limitations.
