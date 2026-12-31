We have successfully deployed CPLCONFIG-38804 to DEV. However, our DEV validation identified a genuine OutOfMemoryError during Redis cache retrieval.

I want you to fix the OOM permanently. Do not disable the Expansion cache as the final solution.

Current findings:
- 715 product IDs populated.
- DB response size: 8.3 MB.
- Cached response size: 67.9 MB.
- Redis GET duration: 19–23 seconds.
- OutOfMemoryError occurred during Redis GET and GraphQL processing.
- Root cause: shared ProdFetr catalog data (configs, config attributes, attribute groups and bundles) is duplicated across product documents.

Your task:

1. Trace the complete cache write and read flow.
2. Identify exactly where shared ProdFetr entities are duplicated.
3. Examine existing Redis cache patterns and repository implementations before proposing changes.
4. Design a normalized cache structure:
   - Store shared ProdFetr entities independently using their IDs.
   - Store product-specific data separately.
   - Maintain references to shared entities.
   - Reconstruct the expected GraphQL response during retrieval.
5. Avoid unnecessary object duplication during deserialization and hydration.
6. Preserve existing GraphQL response structure and business functionality.
7. Maintain cache miss, hit, invalidation and TTL behaviour.
8. Consider backward compatibility with existing Redis entries and safe cache migration.
9. Ensure the solution does not introduce N+1 Redis calls. Use appropriate batch retrieval.
10. Add unit and integration tests covering multiple products sharing the same catalog entities.

Performance validation:
- Compare Redis storage size before and after.
- Measure Redis GET duration.
- Measure Java heap usage during retrieval and GraphQL response construction.
- Verify that the OOM is resolved under realistic dataset volume.
- Confirm no functional regression.

Important:
- Do not disable the cache as the permanent fix.
- Do not increase JVM heap as a substitute for fixing data duplication.
- Do not change unrelated modules or existing cache behaviour.
- Do not commit or push changes yet.

First provide the proposed implementation approach and then implement it. Run the complete relevant test suite and report actual results.

Do not stop at identifying the problem. Our objective is a working, memory-efficient cache implementation.
