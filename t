Based on your completed assessment for CPLCONFIG-38804, proceed with the next implementation analysis.

Our priority is to complete the existing Expansion cache implementation with minimal changes and prepare it for DEV deployment.

Strict requirements:

1. Do not introduce H2, new databases, new dependencies or testing infrastructure.
2. Do not modify unrelated Redis caches or shared cache behavior.
3. Do not change existing GraphQL response behavior.
4. Reuse existing DTOs, repositories, services and configurations.
5. Keep all changes isolated to the Expansion cache implementation.
6. Do not remove existing response-cache functionality.
7. Do not change the shared 24-hour Redis TTL default.

Investigate and determine:

A. GraphQL parity:
Ensure the cached response preserves the same selectable relationships and fields as the existing database response. Identify the minimum changes required.

B. Redis expiry:
Determine how to implement the required 60-minute physical TTL specifically for the Expansion cache without affecting other caches.

C. Write completion:
Verify whether the existing production write operation waits for Redis write completion. If not, identify the smallest safe correction.

D. Persistence:
Use existing project tests and configurations. Do not connect to DEV databases or modify database fixtures without explicit approval.

E. Regression:
Identify the existing tests that must pass to confirm no regression.

First inspect the actual acceptance criteria and existing implementation. Do not assume requirements that are not documented.

Provide:
- Exact files requiring changes.
- Minimum implementation changes.
- Existing test cases to execute.
- Any decisions requiring team approval.

Do not commit, push or deploy yet. Preserve existing working changes.
