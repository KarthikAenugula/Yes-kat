For CPLCONFIG-38394, analyze the existing getAllCardProducts caching implementation in the product-specification-data-service repository and compare it with getProdSbprodByFilter.

1. Trace the existing normal-flow caching implementation end to end, including all classes, methods, Redis keys, list and key-value paths, TTL, scheduled refresh and invalidation mechanisms.
2. Compare normal Card Product entities and table relationships with CPL Expansion entities and table relationships.
3. Identify lazy-loaded relationships and potential serialization issues in the expansion flow.
4. Analyze whether we should cache the complete expansion dataset or individual filtered responses.
5. Identify entity mutations, especially setProdSbprodVers, and recommend how to avoid cross-request data corruption.
6. Identify all create/update/delete operations that should trigger cache refresh or invalidation, including operations in other services if visible.
7. Verify entitlement and product-line filtering behavior to prevent cross-user data exposure.
8. Identify whether the related getHighestVersionActiveAndLegacyCardProductsByFilterProdBuild API shares the same data retrieval logic and could be impacted.
9. Recommend the best implementation approach by reusing existing Redis infrastructure wherever possible.
10. Provide exact classes and methods requiring changes, risks, unit testing strategy and Dev performance validation plan.

Create a markdown document named CPLCONFIG-38394-cache-implementation-plan.md. Support all findings with actual code references and distinguish verified findings from assumptions. Do not modify any application code yet.
