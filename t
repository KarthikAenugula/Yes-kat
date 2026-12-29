# CPLCONFIG-38804 – PSDS Expansion Caching Refactoring

## Background and Objective

Analyze the current Expansion caching implementation in the `product-specification-data-service` (PSDS) repository, specifically the `feature/CPLCONFIG-38804` branch, against the `develop-green` base branch. Verify the actual branch configuration before proceeding.

Based on the technical design and code review discussion with Rajesh on December 29, 2026, we need to refactor the existing caching implementation to reuse existing model DTOs, eliminate unnecessary custom classes, implement individual-object Redis caching, and follow existing caching implementation patterns.

The following requirements must be considered during the analysis.

## 1. Reuse Existing Model DTO

- Do not create any new DTO classes specifically for caching.
- Reuse the existing `ProdSbprodDto.java` from the `product-specification-database-model` repository.
- Repository: `product-specification-database-model`
- Fully qualified class name: `com.jpmc.ccb.cpl.cpl_builder_database_model.dto.ProdSbprodDto`
- Identify whether the required model dependency is already available in PSDS.
- Identify and reuse the existing entity-to-DTO mapping mechanism wherever possible.
- Preserve all existing DTO fields, nested objects and relationships.
- Do not create a reduced representation of the existing DTO.
- Ensure cached and uncached API responses have consistent field coverage.
- Use the existing DTO directly for Redis serialization and deserialization.

## 2. Remove Unnecessary Custom Classes

Rajesh explicitly instructed that we do not need the newly introduced custom DTO and envelope classes.

Identify and remove the following classes introduced as part of CPLCONFIG-38804:

- Custom cache DTO Java class.
- Cache envelope Java class.
- Filter cache envelope Java class.

Additionally:

- Identify the exact class names and file paths.
- Identify all references and dependencies associated with these classes.
- Remove unnecessary imports, serialization logic, helper methods, constants and configurations introduced exclusively for these classes.
- Review the custom mapper and remove it if an existing mapper can be reused.
- Update or remove associated unit tests as appropriate.
- Do not introduce replacement custom DTOs or envelope classes.
- Retain only the service, utility and mapping changes genuinely required for the revised caching implementation.
- Do not remove classes or configurations used by unrelated functionality.

## 3. Individual-Object Redis Caching

The current implementation stores the complete dataset as a list. Rajesh explicitly instructed that we should not cache the entire dataset as a single Redis entry.

The expected implementation is:

- Fetch the required entities from the repository.
- Convert the entities into the existing `ProdSbprodDto` objects.
- Cache each DTO individually against its corresponding unique product or sub-product ID.
- Verify the correct unique identifier from the existing entity and DTO.
- Do not store the complete dataset as a single serialized list.
- Follow the existing Redis key naming conventions.
- Ensure the Expansion cache entries are isolated appropriately from existing Card Product cache entries.

During retrieval:

- Retrieve the individual cached objects.
- Combine all the required objects into the dataset.
- Apply the existing filtering and sorting logic.
- Return the existing GraphQL response structure.

Identify how the complete set of individual cache keys or IDs will be maintained and retrieved without introducing expensive Redis operations or unnecessary database calls.

Do not use expensive Redis key-discovery operations such as KEYS in the production request flow.

## 4. Concurrent Redis Cache Writes

Rajesh mentioned that the existing implementation saves individual objects concurrently in a threaded manner.

- Identify and reuse the existing concurrent Redis write mechanism.
- Avoid introducing a new threading framework if an existing mechanism is available.
- Follow existing executor, thread-pool and concurrency configurations.
- Ensure concurrent writes are completed successfully before treating the dataset as fully cached.
- Handle individual write failures appropriately.
- Avoid excessive Redis calls, uncontrolled thread creation and unnecessary resource consumption.
- Identify whether existing bulk retrieval, pipelining or batching mechanisms can be reused when retrieving individual cached objects.
- Ensure the revised implementation does not introduce an N+1 Redis retrieval problem.

## 5. Refer to Krishna's Existing Implementation

Rajesh mentioned that Krishna previously implemented individual-ID-based caching in PSDS or a related existing implementation.

- Search the current repository and Git history for Krishna's caching implementation.
- Review previous merged PRs and commits related to individual-object Redis caching.
- Identify the relevant classes, methods and implementation patterns.
- Identify how individual objects are saved against their corresponding IDs.
- Identify how concurrent writes are implemented.
- Identify how individual objects are retrieved and combined.
- Identify how cache completeness, expiration and failures are handled.
- Identify how Redis keys and TTL are configured.
- Reuse the existing implementation pattern wherever applicable.

If the implementation cannot be found, explicitly mention this as a dependency requiring clarification from Krishna.

Do not invent an implementation and claim it already exists.

## 6. Reuse Existing GraphQL API and Utility Methods

Rajesh instructed us to follow the existing old filter implementation rather than introduce new APIs.

- Trace the existing `getProdSbprodByFilter` GraphQL API.
- Identify the underlying service, utility and repository methods invoked by this API.
- Identify the corresponding old filter implementation demonstrated by Rajesh.
- Understand how the old filter retrieves data through the existing cache utility before accessing the repository.
- Implement the revised caching at the appropriate existing service or utility level.
- Reuse existing APIs and methods wherever possible.
- Do not introduce unnecessary new APIs.
- Do not duplicate existing filtering, sorting or search logic.
- Preserve existing GraphQL request and response contracts.

Provide the complete call flow from the GraphQL resolver to the service, utility, cache and repository.

## 7. Configurable TTL – Default 60 Minutes

The Expansion cache TTL must be configurable through the application property file instead of being hardcoded in Java.

Review and reuse the existing configuration property wherever applicable:

`psds.prod-sbprod-cache.ttl-minutes=60`

Requirements:

- Configure the default TTL as 60 minutes.
- Do not hardcode the TTL value in Java classes.
- Identify whether this property already exists in the current implementation.
- Reuse the existing property rather than introducing duplicate configuration properties.
- Follow the existing application configuration and property-binding conventions.
- Ensure TTL can be overridden through environment-specific configuration without modifying Java source code.
- Identify how Photon manages Redis TTL and expiration.
- Verify whether Photon supports configurable TTL for individual cache entries.
- Integrate the configurable TTL with the existing Photon Redis caching mechanism.
- Apply the configured TTL to each individual `ProdSbprodDto` cache entry.
- Ensure the expiration mechanism does not affect unrelated Redis cache entries.
- Avoid maintaining duplicate logical and physical expiration mechanisms unless technically required and explicitly justified.
- Review how related cache metadata or ID indexes, if required, remain consistent with individual cache-entry expiration.
- Ensure expired or incomplete cache entries do not result in incomplete API responses.
- Add unit tests for default TTL, overridden TTL and expiration behavior.

Provide the exact property name, configuration file, configuration-binding mechanism and Java class responsible for consuming the TTL.

If Photon does not support the required per-entry TTL configuration, explicitly identify the limitation and propose an alternative for review before implementing it.

## 8. On-Demand Cache Refresh – No Scheduler

Rajesh confirmed that a scheduled cache refresh is not required for the current Expansion implementation because the existing database retrieval performance is approximately 1–1.5 seconds.

The expected behavior is:

### Cache Hit

- Retrieve the individual cached objects from Redis.
- Combine the objects into the required dataset.
- Apply existing filtering and sorting logic.
- Return the response.

### Cache Miss or TTL Expiration

- Retrieve the required data from the repository.
- Convert the entities into existing `ProdSbprodDto` objects.
- Populate the individual Redis cache entries using the existing concurrent write mechanism.
- Apply existing filtering and sorting logic.
- Return the response.

Additional requirements:

- Do not introduce a scheduled cache refresh.
- Handle partial cache misses and expired individual entries.
- Ensure incomplete cached datasets are not returned as complete results.
- Handle concurrent cache misses without causing unnecessary repeated repository calls.
- Preserve graceful fallback to the repository when Redis is unavailable.
- Ensure cache refresh is performed on demand.

## 9. Future-Proof DTO Extensibility

This is a mandatory design requirement.

Rajesh specifically mentioned that additional fields may be introduced in `ProdSbprodDto.java` in the future. Whenever a new field is added to the existing model DTO, we should not need to make additional cache-specific code changes in PSDS.

Ensure the following:

- Use the existing `ProdSbprodDto` directly as the Redis cache value.
- Serialize and deserialize the complete existing DTO.
- Do not maintain a separate cache-specific DTO.
- Do not maintain a hardcoded list of fields for caching.
- Avoid custom field-by-field mapping specifically for the cache.
- Reuse the existing standard entity-to-DTO mapping mechanism.
- Preserve all nested objects and relationships supported by the existing DTO.
- Ensure newly introduced DTO fields are automatically supported by the caching layer once the updated model dependency and required standard mapping are available.
- Ensure adding a new DTO field does not require modifying the cache service, cache utility or cache-specific mapper.
- Review backward compatibility when deserializing previously cached objects after DTO changes.
- Identify any serialization configuration that could prevent automatic support for newly introduced fields.
- Identify whether existing DTO annotations, serializers or mappers could exclude required fields.
- Ensure cached and uncached responses remain consistent.
- Identify whether previously cached objects require invalidation when an incompatible DTO version is deployed.

The objective is to make the caching layer independent of individual DTO field definitions.

A model dependency version upgrade or standard entity-to-DTO mapping change may still be required when the shared model changes. However, no additional cache-specific implementation changes should be necessary.

## 10. Review Existing Filter Response Cache

The current implementation contains both dataset-level caching and filtered-response caching.

- Review whether the separate filtered-response cache is necessary under the revised individual-object caching architecture.
- Identify the impact of removing the filtered-response cache.
- Identify associated custom classes, methods, key generation logic and configuration.
- Remove the custom filter cache envelope class as instructed by Rajesh.
- Preserve existing filtering and search behavior.
- Ensure the revised architecture does not introduce stale or inconsistent filtered responses.
- Avoid maintaining redundant cache layers without a valid performance requirement.
- Ensure user-specific filtering and entitlement restrictions are applied correctly when retrieving shared cached objects.

Provide a recommendation supported by the existing implementation and Rajesh's instructions.

Clearly identify whether retaining or removing the separate filtered-response cache requires further confirmation.

## 11. Backward Compatibility and Regression Impact

Ensure the revised implementation does not impact existing functionality.

Validate the following:

- Existing Card Product functionality.
- Existing GraphQL APIs.
- Existing old and new filter functionality.
- Expansion functionality.
- Product line filtering.
- Product team filtering.
- Existing entitlement-related filtering, wherever applicable.
- Advanced filtering.
- Free-text search.
- Sorting and ordering.
- Empty and null filter handling.
- Existing response structures.
- DTO field and relationship coverage.
- Existing Redis cache consumers.
- Existing feature-toggle behavior, wherever applicable.
- Existing cache configurations used by other modules.

Do not modify unrelated functionality.

## 12. Performance and Reliability

Review the revised implementation for:

- Redis cache-hit performance.
- Redis cache-miss performance.
- Concurrent individual-object writes.
- Combined retrieval of individual objects.
- Redis network round trips.
- Serialization and deserialization overhead.
- Redis memory utilization.
- Large dataset handling.
- Thread-pool utilization.
- Partial cache misses.
- Concurrent requests.
- Cache expiration.
- Cache consistency.
- Redis connection failures.
- Repository fallback.
- Unnecessary repeated repository calls.
- Cache stampede scenarios.
- Incomplete concurrent cache population.

Ensure the revised implementation does not introduce an N+1 Redis retrieval problem or uncontrolled concurrent operations.

Compare the proposed approach against the current full-list caching implementation and identify any performance trade-offs.

Do not assume that individual-object caching automatically improves response times. Identify the required performance measurements.

## 13. Logging and Observability

Review and reuse existing logging conventions.

Ensure appropriate logs are available for:

- Cache hit.
- Cache miss.
- Partial cache miss.
- Cache expiration, where observable.
- Repository fallback.
- Number of objects retrieved.
- Number of individual objects cached.
- Concurrent cache-write completion.
- Individual cache-write failures.
- Cache population duration.
- Combined cache-retrieval duration.
- Overall API response time.
- Redis connectivity failures.

Avoid excessive per-object logging for large datasets.

Ensure the logs provide sufficient information to validate the revised implementation through Splunk without exposing sensitive product data.

## 14. Unit Testing and Validation

Identify the existing unit tests that need to be updated, removed or added.

Cover the following scenarios:

- Successful cache hit.
- Complete cache miss.
- Partial cache miss.
- TTL expiration.
- Default TTL of 60 minutes.
- Configurable TTL override.
- Repository fallback.
- Successful individual-object cache writes.
- Concurrent cache writes.
- Individual cache-write failure.
- Combined retrieval of cached objects.
- Redis unavailable.
- Concurrent cache misses.
- Empty dataset.
- Null and invalid filters.
- Existing advanced filtering behavior.
- Free-text search.
- Sorting and ordering.
- Duplicate object handling.
- Complete DTO serialization and deserialization.
- Cached versus uncached response comparison.
- Compatibility with newly introduced DTO fields.
- Existing Card Product regression scenarios.
- Existing entitlement and user-specific filtering behavior.

Reuse existing testing patterns and frameworks.

Ensure tests associated exclusively with the removed custom DTO and envelope classes are cleaned up appropriately.

## 15. DEV Deployment and Validation Plan

After implementation, prepare a DEV deployment and validation plan.

The validation plan should include:

- Successful application build.
- Unit test execution.
- Regression test execution.
- Application startup validation.
- Redis connectivity validation.
- Initial cache-miss behavior.
- Individual-object cache population.
- Subsequent cache-hit behavior.
- Verification of the configured TTL.
- TTL expiration and on-demand refresh.
- Concurrent cache-write validation.
- Cached and uncached response comparison.
- Existing GraphQL functionality validation.
- Existing Card Product regression validation.
- Splunk log verification.
- Repository call-count comparison.
- API response-time comparison.
- Redis memory and network overhead comparison.

Do not claim deployment or validation has been completed unless supporting evidence is available.

## 16. Expected Analysis Deliverables

Before making any code changes, provide a detailed technical analysis containing:

1. Current caching architecture.
2. Current GraphQL-to-repository call flow.
3. Existing reusable DTO and mapper details.
4. Krishna's existing individual-object caching implementation, if available.
5. Exact classes and files to remove.
6. Exact classes and files to modify.
7. Existing methods that can be reused.
8. Proposed individual-object Redis key structure.
9. Mechanism for identifying and retrieving the complete dataset.
10. Concurrent cache-write mechanism.
11. Combined cache-retrieval mechanism.
12. Existing Photon TTL configuration.
13. Proposed configurable 60-minute TTL implementation.
14. Partial cache-miss and Redis failure handling.
15. Future DTO field extensibility.
16. Filter-response cache recommendation.
17. Backward compatibility and regression impact.
18. Performance risks and mitigation.
19. Logging and observability changes.
20. Unit test changes.
21. DEV deployment and validation plan.
22. Step-by-step implementation plan.
23. Open questions requiring confirmation from Rajesh or Krishna.

For every finding, provide the exact repository name, file path, class name, method name and line numbers wherever available.

Clearly distinguish between:

- Existing implementation verified from the code.
- Changes explicitly requested by Rajesh.
- Additional agreed design requirements.
- Proposed technical improvements.
- Assumptions and unresolved dependencies.

## Important Instructions

- Do not modify any code yet.
- Do not introduce new DTOs.
- Remove unnecessary custom DTO and envelope classes.
- Reuse the existing `ProdSbprodDto.java`.
- Do not cache the entire dataset as a single list.
- Cache individual objects against their corresponding unique IDs.
- Reuse the existing concurrent Redis write mechanism.
- Combine individual cached objects during retrieval.
- Configure the TTL through the property file with a default value of 60 minutes.
- Do not hardcode TTL in Java.
- Reuse the existing Photon caching mechanism wherever applicable.
- Do not introduce a scheduler.
- Do not introduce unnecessary new APIs.
- Ensure future DTO field additions do not require cache-specific PSDS changes.
- Preserve existing filtering, sorting and GraphQL response behavior.
- Do not modify unrelated functionality.
- Do not make assumptions where the existing code or Git history can be verified.
- Do not introduce unnecessary abstractions or overengineer the solution.
- Keep the implementation aligned with existing project coding standards.

First provide the complete technical analysis and proposed implementation plan for review.

Proceed with code changes only after receiving my approval.
