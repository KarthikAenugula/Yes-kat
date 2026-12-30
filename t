We have completed the initial POC remediation for CPLCONFIG-38804. The focused Redis and DTO tests now pass (16/16), and the H2-only test has been removed.

Now proceed with a detailed assessment of the remaining validation gaps.

Important constraints:
- Do NOT introduce H2 or any new database/testing infrastructure.
- Do NOT add new dependencies.
- Do NOT modify unrelated Redis caches or existing application behavior.
- Reuse existing project configurations, DTOs, repositories, services and testing patterns.
- Do not replace existing architecture with a new design.

Tasks:
1. Inspect the existing persistence and lazy-loading implementation.
2. Identify how persistence behavior can be validated using existing project infrastructure.
3. Investigate whether SQL query count and N+1 behavior can be verified using existing tests or configurations.
4. Review the Redis implementation for serialization, TTL, fallback, write completion and concurrent access.
5. Identify any production implementation changes genuinely required.
6. Check compatibility with the existing Spring Boot, Spring Data Redis and Redis configuration.
7. Provide a clear list of files that need modification and explain why.

Do not make production code changes yet.

First provide:
- Current implementation assessment.
- Remaining blockers.
- Exact proposed changes.
- Existing tests that can validate the changes.
- Deployment risks.

Preserve the current working implementation and avoid unnecessary changes.
