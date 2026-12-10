---
name: fix-bug
description: Investigate and fix defects, failing tests, exceptions and behavioral regressions.
---
# Fix Bug

1. Capture expected versus actual behavior and reproduce with minimal input; inspect relevant logs and code only.
2. Identify root cause; add a regression test that fails for the defect when feasible.
3. Implement smallest coherent fix; preserve public contracts and unrelated work. Do not hide symptoms or disable checks.
4. Run regression and nearby tests, then repository verification. If reproduction fails, state uncertainty rather than inventing a cause.
5. Report root cause, fix, evidence and remaining risks.
