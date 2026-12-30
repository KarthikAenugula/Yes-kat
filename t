We are currently in the development and implementation review stage for CPLCONFIG-38804. DEV deployment and environment-level validation will happen only after the implementation is completed and reviewed.

Please revisit the current implementation based on Rajesh's technical guidance.

**1. DTO and Envelope Classes**
- Reuse the existing ProdSbprodDto from the lifecycle model repository.
- Do not introduce new custom DTO, envelope.java or filtercacheenvelope.java classes.
- Review ProdSbprodCacheEnvelope.java and ProdSbprodFilterCacheEnvelope.java.
- If these are newly introduced wrappers that duplicate existing structures, refactor to reuse the existing DTO and response structures.
- Check all references before removing any classes.
- Reuse the existing ModelMapper configuration.

**2. Cache Implementation**
- Maintain a dedicated Expansion cache.
- Keep the existing shared cache behaviour unchanged.
- Use the existing 60-minute TTL property for the Expansion cache.
- Ensure cache reads, writes and fallback behaviour work correctly.
- Preserve existing API and GraphQL response structures.

**3. Fix Identified Issues**
- Investigate the null-versus-empty collection response compatibility issue.
- Verify serialization and deserialization using the existing DTO.
- Avoid unrelated production code changes.
- Do not introduce new dependencies or infrastructure.

**4. Testing at This Stage**
- Run relevant local Maven tests.
- Verify cache hit, cache miss, cache write and fallback scenarios.
- Verify DTO mapping and serialization.
- Check existing regression tests.
- Report any scenarios that cannot be verified locally.

**5. Scope Restrictions**
- Do not deploy to DEV.
- Do not connect to DEV Redis or databases.
- Do not claim DEV validation or environment-level verification.
- Do not commit or push changes.
- Scheduler implementation is not part of the current minimum cache implementation unless separately confirmed by the stakeholders.

**Expected output:**
Provide the list of changes made, files modified/deleted, local test results, remaining issues and items that must be validated after DEV deployment.

Keep the implementation aligned with Rajesh's guidance and the existing project architecture.
