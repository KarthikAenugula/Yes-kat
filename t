Your investigation identifies an unbounded graph traversal as the primary suspected cause of OOM in CPLCONFIG-38804.

I agree with the proposed direction in Section 4, but before implementing it, I want you to validate the following:

1. Confirm that all 11 additional back-links introduced in commit 2df59b6d are covered by the common exclusion boundary.
2. Verify that initializeAllCollections() and the dedicated ModelMapper use exactly the same exclusion rules.
3. Confirm that the walker has proper cycle protection using entity identity/visited tracking.
4. Ensure that the existing Card Product cache path remains unchanged.
5. Verify that Expansion cache behavior, DTO structure, cache keys and TTL remain unchanged.
6. Investigate whether writeFilterResponseAsBytes() can serialize LinkedHashMap directly without changing the actual JSON response structure.
7. Confirm that the heap guard, payload-size limit and concurrency gate fail safely and fall back to the database.
8. Check whether the hourly Card Product cache refresh can overlap with the new cache population.

Important:
- Do not introduce new DTOs or envelopes.
- Reuse existing DTOs and configuration.
- Do not change Rajesh's agreed caching design.
- Do not remove fields without confirming the UI GraphQL selection.
- Do not make unrelated refactoring changes.

Before implementation, provide:
- Exact files and methods that need modification.
- A before/after explanation.
- Potential Expansion and Card Product regression scenarios.
- Unit tests and integration tests required.
- Confirmation that the existing JSON response remains compatible.

Once validated, implement only the minimum necessary changes and run the full Maven package build and relevant regression tests.

Do not consider the fix complete until all tests pass.
