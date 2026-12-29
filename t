I have reviewed your technical feasibility report for CPLCONFIG-38804.

You are approved to proceed with the three isolated technical POCs identified in your report.

Do not perform another general repository analysis. Proceed with practical validation and provide actual test execution results.

## POC 1 – Existing DTO Mapping and Serialization

- Reuse the existing ProdSbprodDto from cpl-builder-database-model:4.2.6.
- Use the actual application ModelMapper configuration.
- Validate mapping from ProdSbprodEntity to ProdSbprodDto and back wherever required by the existing API flow.
- Create representative test data containing all supported nested relationships.
- Validate versions, features, account relations, additional attributes, card-design relationships and data-processing fixed-value lookups.
- Validate circular references between ProdSbprodDto and ProdSbprodVerDto.
- Test complete serialization and deserialization using the existing Redis ObjectMapper configuration.
- Evaluate reference-aware Jackson serialization if the existing configuration fails.
- Do not silently ignore or remove relationships to resolve circular references.
- Validate lazy-loading behavior with an actual persistence context, including after the persistence context is closed.
- Identify any N+1 database query issues.
- Ensure cached and uncached objects have equivalent field coverage.
- Verify that generic mapping and serialization do not require a cache-specific field list.
- Ensure future additions to ProdSbprodDto do not require cache-specific PSDS implementation changes.
- Do not introduce new cache DTOs or envelope classes.
- Do not modify the shared model repository.

## POC 2 – Configurable Physical Redis TTL

- Reuse the existing property psds.prod-sbprod-cache.ttl-minutes.
- Retain the default value of 60 minutes in application.yml.
- Do not hardcode TTL in Java.
- Validate a dedicated Expansion cache region using the existing Redis cache manager and Photon 4.1.7 integration.
- Verify RedisCacheConfiguration.entryTtl(Duration) and named cache-region configuration.
- Verify compatibility with the Photon MetricEnabledCache wrapper.
- Validate physical Redis TTL for individual cached objects.
- Validate configurable TTL overrides using a shorter test-specific duration.
- Verify that expired entries are no longer available.
- Verify that the existing 24-hour TTL for unrelated caches remains unchanged.
- Validate expiration consistency between individual entries and the identifier index.
- Do not introduce a scheduler.
- Do not change the global Redis TTL.
- Do not remove the existing logical TTL implementation until physical expiration has been proven.

## POC 3 – Individual-Object Caching and Combined Retrieval

Use the existing reference implementation identified in origin/develop-cache, particularly CardProductServiceUtil.java.

- Reuse the existing bounded concurrency pattern wherever appropriate.
- Validate CompletableFuture-based concurrent individual-object writes.
- Use the confirmed composite identity consisting of entpProdClsCd and sbprodCd.
- Validate collision-safe Redis key generation.
- Cache individual ProdSbprodDto objects rather than the entire product list.
- Maintain only the identifier index or minimal metadata required for complete retrieval.
- Validate combined retrieval of all individual objects.
- Preserve the original dataset ordering.
- Compare bounded concurrent GET operations against supported cluster-safe pipelined retrieval, if available.
- Do not assume arbitrary multi-key MGET is supported across Redis Cluster slots.
- Avoid concentrating all Expansion cache keys into one Redis Cluster slot without justification.
- Validate individual write failures.
- Validate missing and expired cache entries.
- Validate corrupt cache entries.
- Validate repository fallback when the cached dataset is incomplete.
- Validate concurrent cache population from multiple application instances.
- Evaluate generation-based publication to prevent mixing partially populated datasets.
- Publish the identifier index or active generation only after all required writes succeed.
- Ensure a failed or delayed refresh cannot overwrite a newer valid dataset with stale data.
- Never return an incomplete cached dataset as a successful complete response.
- Keep the implementation simple and avoid unnecessary abstractions.

Generation-based publication is a proposed approach, not yet an approved production design. Validate its necessity and compare it with the existing implementation pattern.

## POC Scope and Restrictions

- Create isolated test classes and test-specific configurations only.
- Do not modify production Java classes or production configuration files.
- Do not remove existing cache classes yet.
- Do not modify unrelated functionality.
- Do not overwrite or revert existing work.
- Do not introduce new production dependencies without approval.
- Use synthetic or approved non-sensitive test data.
- Use existing approved local test infrastructure.
- Do not connect to production Redis or databases.
- Do not deploy any changes.
- Do not commit or push changes.
- If an integration environment or required dependency is unavailable, clearly report the limitation rather than claiming the test passed.
- Mock-based tests must not be presented as proof of actual Redis Cluster or physical TTL behavior.

## Filter-Response Cache

The proposed removal set is:

- ProdSbprodResponseCacheService.java
- ProdSbprodFilterCacheEnvelope.java
- ProdSbprodCacheDto.java
- ProdSbprodCacheEnvelope.java
- ProdSbprodCacheMapper.java

Do not remove these classes during the POC phase.

Verify that the proposed replacement can preserve the existing filtering, myProductLines restrictions, entitlement-related behavior, free-text search, sorting and GraphQL response structures.

The final removal decision will be made after reviewing the POC results.

## Expected Output

After executing the POCs, provide:

1. POC execution summary with PASS, FAIL or BLOCKED status.
2. Exact test classes and methods created.
3. Exact commands executed.
4. Actual number of tests executed, passed, failed and skipped.
5. DTO mapping and relationship validation results.
6. Serialization and circular-reference validation results.
7. Lazy-loading and database-query findings.
8. Actual Redis TTL validation results.
9. Confirmation that unrelated cache TTLs remain unchanged.
10. Concurrent individual-write results.
11. Combined retrieval and performance comparison.
12. Partial-cache-miss and failed-write handling results.
13. Multi-instance consistency findings.
14. Recommended production implementation approach.
15. Exact production files that will need modification.
16. Remaining blockers and questions for Rajesh or Krishna.
17. Git status and list of files created or modified.

Provide actual test evidence rather than only theoretical conclusions.

All future deployment and performance validation must target DEV only.

Stop after completing the POCs and wait for my approval before proceeding with production implementation changes.
