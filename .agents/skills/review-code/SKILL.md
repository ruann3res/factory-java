---
name: review-code
description: Review a diff or pull request for defects, architecture, security, tests and maintainability.
---
# Review Code

1. Read the diff and acceptance criteria; inspect surrounding code only as necessary. Preserve working tree; do not edit unless explicitly asked.
2. Check behavior, null/error paths, authorization, data integrity, transaction boundaries, concurrency, external failure handling and tests.
3. Check architecture against docs/architecture.md and existing ArchUnit rules. Flag unjustified abstraction or contract duplication only when consequential.
4. Run relevant non-destructive checks when available. Never execute against production.
5. Return findings in severity order with file:line, impact and actionable fix; distinguish verified defects from questions. If none, say so and disclose testing limits.
