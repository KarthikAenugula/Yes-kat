We have completed the technical assessment for CPLCONFIG-38804. Now proceed with the minimum required implementation.

Follow these strict instructions:

1. Do not introduce H2, new dependencies, new databases, or new testing infrastructure.
2. Do not create new DTOs, envelopes, or unnecessary classes.
3. Reuse existing DTOs, ModelMapper, services and configurations.
4. Do not modify unrelated Redis caches.
5. Do not change the shared 24-hour Redis TTL default.
6. Use the existing Expansion-specific 60-minute configuration property.
7. Preserve existing API responses and backward compatibility.
8. Do not introduce unnecessary architectural changes.

Implementation tasks:

A. GRAPHQL / DTO MAPPING
- Correct the Expansion cache mapping using existing shared DTOs.
- Preserve the existing data relationships and fields.
- Verify database response versus dataset-cache response versus response-cache response.
- Avoid manually maintaining duplicate field lists.

B. REDIS TTL
- Configure physical 60-minute expiry specifically for Expansion.
- Keep all other Redis cache behavior unchanged.
- Verify actual expiration rather than only logical timestamp checks.

C. REDIS WRITE
- Ensure Expansion cache writes are completed before reporting success.
- Do not modify the shared Redis writer if it affects other services.
- Keep the correction isolated to the Expansion cache manager.

D. SCHEDULER
- Inspect the existing project for reusable scheduling infrastructure.
- Do not invent cadence, concurrency, retry settings or ownership.
- Do not introduce a new scheduler implementation without confirmation of these settings.
- Clearly identify this as a pending acceptance criterion if confirmation is unavailable.

E. TESTING
- Reuse existing test classes and project infrastructure.
- Add only focused test cases to existing test classes where necessary.
- Do not introduce H2 or any new test framework.
- Validate DTO mapping, cache hit/miss, physical TTL, write completion and backward compatibility.
- Run the existing focused regression suite.

F. FINAL VERIFICATION
- Run Maven tests.
- Run Maven package/build.
- Review all modified files and Git diff.
- Confirm no unrelated files or configurations were changed.
- Report exact test results and any remaining blockers.

Important:
Implement the cache changes now. Do not commit, push or deploy yet.

At the end provide:
1. Files modified.
2. Changes implemented.
3. Tests executed and results.
4. Scheduler status.
5. Build status.
6. Remaining blockers for DEV deployment.

Keep the implementation minimal and consistent with the existing project architecture.
