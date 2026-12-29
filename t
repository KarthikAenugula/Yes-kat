Act as a senior Java Spring Boot backend engineer and perform a comprehensive technical review of the current feature branch implementation for Jira story CPLCONFIG-38804.

**Story:** Implementation of getProdSbprodByFilter cache analysis and CPL Expansion scheduler.

**Repository:** product-specification-data-service

**Objective:** Prepare a detailed technical review document for a discussion with Rajesh regarding the new independent Redis cache implementation, excluded relationships, consumer compatibility, performance and remaining implementation work.

Create a single Markdown file named:

`CPLCONFIG-38804_Technical_Review.md`

Include the following sections.

## 1. Story and Git Branch Details

- Current feature branch name.
- Base branch and relevant commit history.
- List of all added, modified and deleted files compared with develop-green.
- Purpose of each change.
- Current implementation status.
- Pending requirements and known blockers.

## 2. Existing Implementation Before Cache Changes

- Explain the original getProdSbprodByFilter execution flow.
- Identify the GraphQL resolver, controller, service, repository and database interactions.
- Explain the existing filtering, lifecycle selection and ordering logic.
- Identify the relationships retrieved from the database.
- Explain the original performance concerns with supporting code evidence.

## 3. New Cache Implementation

Explain the complete implementation of:

- getProdSbprodByFilter
- ProdSbprodCacheService.java
- ProdSbprodCacheMapper.java
- ProdSbprodCacheDto.java
- ProdSbprodCacheEnvelope.java
- All other newly added or modified classes.

For each class, provide:

- Exact file path.
- Class and method names.
- Current line numbers.
- Purpose and responsibilities.
- Relevant code snippets with explanations.
- How it interacts with other components.

Provide a Mermaid sequence diagram showing the complete request execution flow for cache hits, cache misses, expiration and Redis failures.

## 4. Redis Cache Configuration

Explain:

- Cache key PROD_SBPROD_LIST.
- Redis configuration and cache namespace.
- Cache serialization and deserialization.
- Logical TTL and physical Redis TTL, if applicable.
- psds.prod-sbprod-cache.ttl-minutes configuration.
- Default TTL of 60 minutes.
- Cache enabled/disabled configuration.
- Cache population and refresh behavior.
- Cache eviction and invalidation.
- Database fallback mechanism.
- Concurrent requests and duplicate cache population.
- Cache isolation from the existing Card Product flow.
- How mutable objects and in-place filtering are handled.
- Potential stale data and memory consumption concerns.

Verify all configuration values against the current code rather than assuming they are implemented.

## 5. Excluded Relationships – Main Discussion With Rajesh

Analyze the following relationships that were excluded from the cached response:

1. prodSbprodVerFetrsByProdSbprodVer and the feature master.
2. prodDataProcFixValLkpsByProdSbprod.
3. prodSbprodAcctRelsByProdSbprod.
4. prodSbprodVerCardProdCardDsgnsByProdSbprodVer.

For each relationship, explain:

- What business data it represents.
- Its entity class and database relationship.
- How the original database response populates it.
- Why it is excluded from the current cache implementation, if documented.
- Whether it returns an empty list, null or another value on a cache hit.
- Whether it is populated on a cache miss.
- Whether excluding it changes the API response contract.
- Whether it is used by any existing consumer identified in the available workspace.
- Potential functional impact if a consumer requests it.
- Exact changes required to include it in the cache if Rajesh confirms it is needed.

Provide a comparison table with the following columns:

Relationship | Original DB Response | Cache Miss Response | Cache Hit Response | Consumer Usage | Potential Impact | Required Changes

## 6. GraphQL Consumer Analysis

- Locate the GraphQL schema for getProdSbprodByFilter.
- List all supported input parameters and response fields.
- Identify all available callers and consumer queries in the workspace.
- Search automation tests, GraphQL queries, integration tests and configuration files.
- Verify the automation test selecting entpProdClsCd and sbprodCd.
- Determine whether any identified consumer requests the four excluded relationships.
- Identify whether getProdSbprodByFilter is exclusively used by CPL Expansion or also used by other workflows.
- Identify any missing consumer repositories that need to be reviewed.
- Explain whether GraphQL selection sets can be used to determine if the cache contains sufficient data for a request.
- Recommend a safe approach if a consumer requests fields that are not present in the cache.

Do not conclude that the actual Expansion consumer does not require these relationships simply because the automation test does not request them.

## 7. Normal Card Product Flow

Analyze getHighestVersionActiveAndLegacyCardProductsByFilterProdBuild.

Explain:

- Its existing execution flow.
- Whether it continues to retrieve data from the database.
- Whether it shares any components with the new cache implementation.
- How we ensure the normal Card Product flow remains unaffected.
- Potential regression risks.

## 8. Performance Analysis

Review available performance evidence and explain:

- Original database response time.
- Cache miss response time.
- Cache hit response time.
- Redis retrieval time.
- JSON deserialization time.
- DTO-to-entity mapping time.
- Filtering and response preparation time.
- Dataset size.
- Cache payload size.
- Potential reasons for the previously observed 40–60 ms performance overhead in Dev.
- Whether the performance issue has been resolved.
- Full-dataset caching versus filtered-response caching.
- Advantages and disadvantages of both approaches.
- Recommended performance validation strategy using representative Test or Pre-prod workloads.

Clearly distinguish measured results from theoretical performance expectations.

Do not fabricate performance numbers or claim that acceptance criteria are satisfied without supporting evidence.

## 9. Logging and Splunk Validation

Identify:

- Cache hit log messages.
- Cache miss log messages.
- Cache expiration log messages.
- Cache population log messages.
- Redis failure and database fallback log messages.
- Application name and logging identifiers.
- Relevant Flow and Component values.
- Available Splunk queries for validating cache behavior.
- Available Splunk queries for comparing API response times.

Include actual log evidence if accessible. Otherwise, provide suggested queries and explicitly mark validation as pending.

## 10. Unit and Integration Testing

- List all newly added and modified test classes.
- Explain each test scenario and its expected result.
- Verify cache hit, miss, expiration, disabled cache and Redis failure scenarios.
- Verify cache mapper tests.
- Verify excluded relationship behavior.
- Verify filtering and ordering consistency.
- Verify response consistency between cache hits and database responses.
- Identify missing test scenarios.
- Confirm the latest available test execution results.

Previously reported results were 1,026 passing unit tests, including 15 new tests. Verify these against the latest available test reports.

## 11. Deployment and Pipeline Changes

- Explain changes made to spinnaker-trigger.yml.
- Explain the temporary feature branch deployment configuration.
- Identify changes that must be reverted before merging.
- Provide available deployment status for psds-dev-v1 and psds-dev-v2.
- Identify environment-specific Redis configuration.
- List any deployment or configuration dependencies.

## 12. CPL Expansion Scheduler

- Identify the current scheduler implementation status.
- Locate existing Expansion job entry points.
- Identify impacted repositories, classes and configuration files.
- Explain required cron expression, concurrency, retry and failure-handling configuration.
- Identify what is completed and what is pending.
- Identify questions requiring clarification from Rajesh or Navina.

Do not mix the separate Admin and Product Inventory Export story into this implementation. Mention it only as a downstream dependency or regression impact area.

## 13. Acceptance Criteria Mapping

Map every acceptance criterion from CPLCONFIG-38804 to:

Acceptance Criterion | Implementation Details | Supporting Evidence | Status | Pending Work

Use the statuses Completed, In Progress, Pending or Requires Confirmation.

## 14. Questions for Rajesh

Prepare the important technical questions that need clarification, particularly:

- Does the actual CPL Expansion consumer request any of the four excluded relationships?
- Which repository contains the actual consumer GraphQL query?
- Is the current lightweight cache DTO sufficient?
- Should cache-hit responses preserve all original relationships?
- Should requests requiring excluded fields bypass the cache or should the cache be extended?
- Is the current TTL and invalidation strategy acceptable?
- Should we retain full-dataset caching or consider filtered-response caching?
- What performance validation is required before raising the PR?
- What scheduler configuration is expected?

## 15. Technical Review Meeting Preparation

Prepare at least 25 potential questions Rajesh or Navina might ask about the implementation.

For every question, provide:

- A short, natural first-person spoken answer.
- A detailed technical explanation.
- Supporting class, method and line number references.
- Any limitations or pending confirmations.

Include a two-minute opening explanation covering the implementation, validation results, current concerns and next steps.

## 16. Final Implementation Summary

Summarize:

- What has been implemented.
- What has been tested.
- What has been deployed.
- What is working.
- What is not yet verified.
- What requires Rajesh's confirmation.
- What needs to be completed before raising the PR.

**Important instructions:**

- Analyze the actual current codebase and Git changes.
- Include exact file paths, class names, method names and line numbers.
- Include relevant code snippets rather than generic explanations.
- Clearly distinguish verified facts, assumptions and recommendations.
- Do not invent implementation details, test results or performance metrics.
- Do not modify any Java, YAML, XML, test or configuration files.
- Do not commit or push any changes.
- Only create CPLCONFIG-38804_Technical_Review.md.
- Do not include credentials, secrets, tokens or sensitive customer data.
- Make the document self-contained so another technical reviewer can understand the complete implementation without accessing the repository.
