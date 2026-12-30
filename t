Continue working on CPLCONFIG-38804 from the current implementation. Do not restart the implementation or rewrite already completed changes.

Our current objective is to complete development and prepare the changes for DEV deployment.

Follow Rajesh's technical guidance strictly:

1. Reuse the existing ProdSbprodDto from the lifecycle model.
2. Reuse the existing ModelMapper configuration.
3. Do not introduce any new DTO, envelope or duplicate model classes.
4. Keep the dedicated Expansion Redis cache with its configured physical TTL and synchronous writes.
5. Do not modify the existing shared Redis cache configuration or its 24-hour TTL.
6. Do not introduce scheduler functionality unless explicitly requested.

Before considering development complete:

- Verify all deleted DTO and envelope classes have no remaining production-code references.
- Verify dataset and response cache hit, miss, write and fallback behaviour.
- Verify null-versus-empty collection handling and ensure GraphQL response compatibility.
- Check product versions, additional attributes, account relations, fixed-value lookups and card-design relationships.
- Review the implementation for unnecessary or unrelated changes.
- Run relevant unit tests, regression tests and the full Maven build.

**Our execution sequence:**

1. Complete implementation.
2. Resolve any remaining technical issues.
3. Complete local testing.
4. Confirm readiness for DEV deployment.
5. Deploy to DEV only after the implementation is ready.
6. Perform actual DEV validation for Redis connectivity, cache hit/miss, TTL expiration, GraphQL response consistency and application logs.
7. Once DEV validation is successful, proceed with PR and code review.

Important:
- We are still in development.
- Do not claim DEV deployment or environment-level validation has happened.
- Do not commit, push, raise a PR or initiate code review at this stage.
- Do not modify files unnecessarily if the existing implementation already satisfies the requirements.

First inspect the current implementation and identify only the remaining work. Then proceed with the required fixes and local validation.
