We are working on CPLCONFIG-38804 in the product-specification-data-service repository.

I need you to perform a thorough root-cause analysis and implement a minimal, production-safe fix for the OutOfMemoryError (OOM) occurring during the Expansion cache processing.

IMPORTANT: Do not solve this by simply increasing heap memory, adding arbitrary memory thresholds, or introducing unnecessary defensive mechanisms. Fix the underlying application-level memory problem.

## 1. Understand the existing architecture first

Before modifying anything:

- Review the complete existing cache implementation.
- Review the previous caching patterns used in this repository.
- Understand ProdSbprodCacheService, ProdSbprodResponseCacheService, RedisElasticCacheService, ProdSbprodCacheMapper and related classes.
- Trace the complete execution flow from database retrieval to entity initialization, ModelMapper conversion, serialization and Redis cache write.
- Identify exactly where excessive object creation, recursive traversal, lazy loading or duplicate serialization occurs.
- Compare the current implementation with the established Expansion caching design and previous team decisions.

Do not start changing code until you understand the complete flow.

## 2. Fix the actual OOM root cause

Investigate these areas carefully:

A. Entity graph traversal:
- Inspect initializeAllCollections() and all recursive traversal methods.
- Identify circular references, bidirectional relationships and unnecessary back-references.
- Prevent infinite or unnecessarily deep graph traversal.
- Use identity-based cycle detection rather than relying on entity equals/hashCode.
- Ensure Hibernate proxies are handled safely.
- Avoid initializing collections that are not required by the existing API response.
- Ensure the traversal does not repeatedly visit the same entity.

B. ModelMapper:
- Review how the entity graph is converted into existing DTOs.
- Prevent unnecessary relationship traversal and duplicate object creation.
- Ensure mapper exclusions and collection initialization rules are consistent.
- Do not remove fields required by the existing GraphQL/API response.

C. Serialization:
- Investigate whether valueToTree or intermediate JSON structures are creating unnecessary copies of large objects.
- Avoid holding multiple complete representations of the same dataset in memory.
- Preserve the existing serialized response structure and field ordering where required.
- Do not change the existing API response contract.

## 3. Apply one consistent graph boundary

Review all circular-reference fields, back-links and card-domain relationships.

The graph boundary must be consistently applied to:
- Entity collection initialization.
- ModelMapper conversion.
- Cache serialization.

Do not allow the walker to initialize a relationship that the mapper subsequently excludes.

Do not exclude legitimate business relationships simply to reduce memory consumption.

Verify that the Card Product processing path remains unchanged.

## 4. Preserve existing caching decisions

Strictly follow these previously agreed decisions:

- Reuse existing ProdSbprodDto.
- Reuse the existing ModelMapper configuration.
- Do not introduce new DTOs, envelopes or wrapper classes.
- Preserve existing Redis cache keys and key-generation logic.
- Preserve PROD_SBPROD_LIST and PROD_SBPROD_FILTER:<sha256> where applicable.
- Preserve the 60-minute logical cache TTL.
- Preserve the existing 24-hour physical Redis TTL.
- Store individual objects by ID and reconstruct the required collection when reading.
- Keep Expansion cache processing isolated from existing non-Expansion flows.
- Do not introduce a scheduler or periodic refresh mechanism.
- Do not change existing filtering, ordering, authorization or database fallback behavior.

## 5. Avoid unnecessary memory-management code

Do not introduce:
- Arbitrary heap thresholds.
- Arbitrary payload-size restrictions.
- Unnecessary Runtime memory polling.
- Additional garbage collection calls.
- System.gc().
- Unnecessary synchronization or global locks.
- New dependencies.
- Changes to ECS task memory or AWS infrastructure configuration.
- Catching OutOfMemoryError and treating it as a normal recoverable exception.

First fix unnecessary graph traversal, object duplication and serialization overhead.

Only introduce a bounded processing mechanism if it is technically necessary and does not change existing business behavior. Explain why before implementing it.

## 6. Preserve existing functionality

The fix must not break:

- Existing Expansion cache hits and misses.
- Cache population.
- Database fallback.
- Existing filtering and sorting.
- GraphQL response compatibility.
- Card Product functionality.
- Hibernate lazy-loading behavior.
- Existing DTO fields and relationships.
- Existing cache invalidation and TTL behavior.
- Concurrent requests.

Do not modify unrelated CPLCONFIG stories or existing Card Product functionality.

## 7. Mandatory testing

Add or update focused tests covering:

1. Circular entity references.
2. Bidirectional relationships.
3. Large entity graphs.
4. Repeated references to the same entity.
5. Hibernate proxy handling.
6. Null and empty collections.
7. Correct DTO mapping.
8. Serialized payload compatibility with the previous implementation.
9. Cache miss followed by cache population.
10. Cache hit without unnecessary database access.
11. Database fallback.
12. Concurrent cache requests.
13. Card Product regression.
14. Expansion filtering and ordering.

Run the complete Maven test suite.

Also perform a realistic large-dataset test to verify that graph traversal and serialization remain bounded and that the implementation does not retain unnecessary duplicate object graphs.

Do not claim OOM is fixed based only on unit tests. Explain what can and cannot be established without running the application under representative memory conditions.

## 8. Final review before completion

Before considering the work complete:

- Review every modified file.
- Check for unrelated changes.
- Check for duplicate logic.
- Check for unnecessary heap guards and payload limits.
- Verify that existing cache behavior is preserved.
- Verify that the existing API response is unchanged.
- Confirm that no new DTOs or dependencies were introduced.
- Run the complete test suite.

Do not commit or push anything.

## 9. Final report

Provide:

1. Exact root cause of the OOM.
2. Which methods and classes caused excessive memory consumption.
3. What changes were made and why.
4. Which changes were deliberately avoided.
5. Before-and-after execution flow.
6. Tests executed and results.
7. Remaining risks.
8. Whether the implementation is ready for Rajesh's review.

IMPORTANT: Prefer the smallest correct fix over a large refactoring. Do not consider the task complete until the underlying cause is addressed and all regression tests pass.
