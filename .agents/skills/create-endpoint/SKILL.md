---
name: create-endpoint
description: Create or modify Spring REST endpoints, including request/response contracts, ports, business behavior and tests.
---
# Create Endpoint

1. Identify the acceptance criteria, authorization, HTTP contract and closest existing endpoint; inspect related tests.
2. Extend existing controller, DTO container, input port and use case where cohesive. Update domain behavior and output ports only when necessary.
3. Validate inputs at the boundary and invariants in the domain. Keep controllers thin. Reuse existing error conventions. Check pagination and transaction requirements if relevant.
4. Add success, invalid input, authorization and relevant error tests. Run focused tests then repository verification.
5. Report changed files, actual test results and risks.
