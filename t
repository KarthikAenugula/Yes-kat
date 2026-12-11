Continue the analysis of CPLCONFIG-38394 using the existing implementation plan and the actual PSDS repository.

Naveena has already confirmed the following architectural decisions:

1. CPL Expansion caching must be completely independent of the normal Card Product flow.
2. Create separate DTOs for expansion.
3. Create a separate expansion Redis service.
4. Create separate utility/helper classes wherever required.
5. Maintain independent cache keys and expansion-specific caching logic.
6. The existing normal Card Product implementation should only be used as a reference.
7. The normal flow will eventually be removed, so expansion must not depend on it.

### Objective

Before implementation, investigate the repository thoroughly and resolve as many technical questions as possible through actual code analysis. Do not unnecessarily ask Naveena questions that can be answered from the repository.

Add all findings under a new section in the existing document:

# Section C – Repository Investigation and Technical Decisions

### 1. Expansion API analysis
- Trace getProdSbprodByFilter from GraphQL to the repository layer.
- Identify all classes and methods involved.
- Identify the complete expansion table and entity relationships.
- Identify all required fields and lazy-loaded collections.
- Verify the actual GraphQL response structure.

### 2. Expansion DTO design
- Identify the exact DTO structure required.
- Map parent and child entities.
- Identify all fields required by the existing filtering logic.
- Check serialization and deserialization compatibility.
- Identify circular references and lazy-loading issues.
- Ensure no normal Card Product DTO dependency.

### 3. Independent Redis implementation
Identify the minimum required:
- Expansion Redis service.
- Expansion DTOs.
- Expansion utility/helper classes.
- Cache key constants.
- Configuration properties.
- Serialization/deserialization logic.

Reuse only common Redis infrastructure where appropriate.

### 4. Cache strategy
Analyze the existing expansion API and determine whether complete dataset caching or filtered-response caching is more suitable.

Explain the recommendation based on:
- API execution flow.
- Filtering behavior.
- Data relationships.
- Cache payload size.
- Database access frequency.
- Existing business logic.

Do not simply copy the normal Card Product implementation.

### 5. Cache refresh and invalidation
Search the repository for:
- Existing refresh endpoints.
- Scheduler implementations.
- Product and subproduct create/update/delete operations.
- Lifecycle status changes.
- Relevant service methods that modify expansion data.

Determine the appropriate independent expansion cache refresh mechanism.

Identify the existing TTL configuration and recommend an appropriate expansion configuration based on available code evidence.

### 6. Existing functionality
Verify that the proposed caching approach preserves:
- Product-line filtering.
- Lifecycle filtering.
- Search functionality.
- Facet calculations.
- Version selection.
- Existing response structure.
- Ordering and duplicate handling.

### 7. Exact code changes
Prepare a table containing:
- New classes.
- Existing classes to modify.
- Methods requiring changes.
- Configuration changes.
- Required unit tests.
- Integration and Dev testing.

Include actual package names and file paths.

### 8. Repository findings versus pending decisions

For every technical question, classify it as:

A. Verified from repository code – provide evidence.

B. Recommended technical approach – explain the reasoning.

C. Cannot be determined from repository – explain exactly why.

Only items in category C should be considered for discussion with Naveena.

Do not generate a long list of questions for Naveena. Keep any genuinely necessary business or functional clarification to a minimum.

### 9. Implementation readiness

Provide a final summary:
- What Naveena has already confirmed.
- What Copilot verified from the repository.
- What implementation approach is recommended.
- Exact classes and methods to change.
- Any genuine blockers.
- Whether the design is ready for implementation.

### Important restrictions
- Do not modify application source code.
- Do not start implementation.
- Do not introduce dependencies on normal Card Product services, DTOs or utilities.
- Do not expand the Jira scope.
- Do not invent missing code details.
- Do not overwrite existing Sections A and B.
- Add all findings exclusively under Section C.

The goal is to resolve technical uncertainties through repository investigation and finalize the implementation design before coding.
