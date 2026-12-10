Based on the implementation plan prepared for CPLCONFIG-38394, perform further code-level analysis and clarify the following points before we proceed with implementation.

1. Identify the actual CPL Expansion scheduler, its repository, GraphQL query, execution frequency and concurrency. Confirm which PSDS API it invokes.

2. Verify whether existing ProdSbprod DTOs are available and sufficient for caching all the required fields without introducing new DTOs.

3. Analyze the existing Redis caching configuration and confirm the effective TTL for `CARD_PROD_LIST`. Can we reuse the same configuration for `PROD_SBPROD_LIST`?

4. Identify all callers of `/refreshCacheProductSpecificationData` and confirm whether product activation, lifecycle status changes and product-line updates trigger cache refresh.

5. Verify whether `getProdSbprodByFilter` and `getHighestVersionActiveAndLegacyCardProductsByFilterProdBuild` can safely reuse the same cached dataset without affecting ordering, duplicate handling or existing response behavior.

6. Check how the existing cache refresh mechanism handles multiple pods, concurrent requests and cache misses. Identify whether a distributed lock is already available.

7. Analyze whether the existing cache implementation can be reused with minimal code changes instead of introducing unnecessary new components.

8. Verify how `myProductLines` filtering and entitlement behavior will be preserved when serving data from Redis.

9. Confirm whether cache configuration changes can take effect without application redeployment.

10. Identify any additional repositories that require changes to satisfy the complete Jira acceptance criteria.

For each finding, provide the repository name, class name, method name, file path and relevant code references.

Clearly separate verified findings, assumptions, risks and questions requiring team confirmation.

Do not make any code changes yet. Update the existing `CPLCONFIG-38394-cache-implementation-plan.md` document with the findings.
