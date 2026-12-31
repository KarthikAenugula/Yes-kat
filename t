We are seeing an OutOfMemoryError (OOM) after deploying the CPLCONFIG-38804 caching changes to DEV.

I need you to investigate the actual root cause before making any code changes.

Please review the current implementation, especially:

1. `initializeAllCollections` and full product graph loading.
2. Full-dataset DTO copying and Redis serialization.
3. Heap allocation during cache population.
4. Concurrent requests and potential duplicate cache population.
5. Existing Redis cache implementation and Expansion cache isolation.
6. Any differences between the previous implementation and our current implementation that could increase JVM memory consumption.

**Important constraints:**

- Follow Rajesh's previously agreed caching design.
- Reuse existing DTOs and ModelMapper configuration.
- Do not introduce new DTOs, envelopes, dependencies, databases or schedulers.
- Do not disable caching as the permanent solution without discussing it.
- Do not change the existing Expansion cache behavior.
- Avoid unnecessary architectural changes.

**Evaluate these approaches:**

- Heap-aware cache population.
- Product-count or payload-size limits.
- Avoiding unnecessary full-dataset copies.
- Reducing memory consumption during serialization.
- Preventing duplicate concurrent cache population.

For each approach, explain its benefits, limitations and potential impact.

First provide:

1. Exact suspected root cause with supporting code references.
2. Evidence needed from DEV logs or heap analysis.
3. Recommended minimal fix.
4. Potential regression risks.
5. Testing strategy.

Do not modify any files yet. Wait for my approval before implementing the proposed fix.
