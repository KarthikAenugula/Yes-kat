Update the existing CPLCONFIG-38394-cache-implementation-plan.md based on the latest technical discussion with Naveena.

The following requirements have been clarified:

- CPL Expansion will eventually replace the normal Card Product flow.
- Expansion caching must be completely independent of the normal flow.
- Use the existing normal-flow caching implementation only as a reference.
- Do not reuse normal Card Product DTOs, service classes or utility classes that may be removed in the future.
- Create expansion-specific DTOs, Redis service classes, utility classes and cache keys wherever required.
- Common Redis infrastructure can be reused, provided it does not create a dependency on the normal flow.

Perform the following code-level analysis:

1. Trace all expansion table and entity relationships involved in the `getProdSbprodByFilter` API.
2. Identify all required lazy-loaded relationships and fields that need to be included in the expansion cache.
3. Review the existing normal-flow DTO structure and propose an independent expansion-specific DTO structure, including field mappings and nested relationships.
4. Analyze the existing list and key-value caching patterns and recommend which approach is suitable for expansion.
5. Propose independent expansion Redis service and utility classes, following existing PSDS coding standards.
6. Analyze how cache population, refresh, expiration and database fallback should work independently of the normal flow.
7. Ensure existing filtering, lifecycle selection, product-line filtering and API response behavior remain unchanged.
8. Verify that removing the normal Card Product flow in the future will not break expansion caching.
9. Provide the exact list of new classes, existing classes requiring modification, methods and configuration changes.
10. Identify any remaining technical clarifications or blockers.

Keep the analysis strictly within CPLCONFIG-38394 acceptance criteria. Do not optimize unrelated APIs or introduce unnecessary infrastructure changes.

Support all findings with actual code references. Clearly distinguish verified findings from proposed changes and assumptions.

Update the existing implementation plan. Do not modify any application code yet.
