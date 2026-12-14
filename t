# CPLCONFIG-38394 – Final Technical Design Document for Architecture Review

## Background

We have already completed multiple rounds of analysis for the CPL Expansion caching story and documented the findings in `CPLCONFIG-38394-cache-implementation-plan.md` under Sections A, B and C.

During today's standup, Naveena requested a concrete technical implementation document covering the complete proposed solution, including expansion table connectivity, for review and approval by Rajesh and Aravind during the mid-sprint review on Wednesday, December 16, 2026.

The implementation must not begin until the proposed design is reviewed and approved.

## Objective

Review the existing Sections A, B and C, validate the findings against the actual repository and Jira acceptance criteria, resolve inconsistencies wherever possible, and consolidate everything into a single professional technical design document.

Create a new document named:

`CPLCONFIG-38394-Technical-Design-Review.md`

Preserve the existing analysis document for reference.

The new document should be suitable for attaching directly to the Jira story and presenting during the architecture review.

## Confirmed Architectural Direction

Based on previous discussions with Naveena:

- CPL Expansion caching must be independent of the normal Card Product flow.
- Create separate expansion-specific DTOs.
- Create a separate expansion Redis service.
- Create expansion-specific utility/helper classes wherever required.
- Maintain independent cache keys and caching logic.
- Use the existing normal Card Product implementation only as a reference.
- Reuse common Redis infrastructure only where it does not introduce dependencies on the normal flow.
- The normal Card Product flow will eventually be removed.
- Existing CPL Expansion functionality must not be impacted.

## Required Document Structure

### 1. Executive Summary

Provide a concise overview covering:

- Jira story objective.
- Current performance problem.
- Root cause identified during analysis.
- Proposed solution.
- Expected benefits.
- Current implementation readiness.

Keep this section understandable to technical leads without requiring them to read the complete document.

### 2. Jira Requirements and Acceptance Criteria

Review the actual Jira description and acceptance criteria available in the existing analysis.

Map every acceptance criterion to the proposed technical solution.

Clearly identify whether each acceptance criterion is addressed.

Do not invent acceptance criteria. If the original Jira details are unavailable, explicitly mention that limitation.

### 3. Current Implementation and Problem Statement

Analyze the existing `getProdSbprodByFilter` API.

Document:

- GraphQL entry point.
- Service layer.
- Repository layer.
- Database retrieval mechanism.
- Existing filtering logic.
- Entity relationships and lazy-loading behavior.
- Why repeated database calls occur.
- Why the current implementation requires caching.

Include actual class names, method names and repository file paths.

Provide a Mermaid sequence diagram showing the current request flow.

### 4. Expansion Database Table Connectivity

This is a critical section specifically requested by Naveena.

Investigate the actual expansion entity mappings, repository queries, database model and available schema definitions.

Document:

- Primary expansion tables.
- Related tables.
- Parent-child relationships.
- Primary keys and foreign keys.
- One-to-one, one-to-many and many-to-one relationships.
- Lazy and eager loading behavior.
- Version-related table connectivity.
- Product-line and lifecycle-related relationships.
- Tables and fields required by the target API.
- How the interconnected data will be represented in the proposed cache DTOs.

Include a table with the following columns:

| Table | Related Table | Relationship | Join Column | Purpose | Required in Cache |

Create a Mermaid ER diagram showing the actual expansion table connectivity.

Do not assume or invent table names, join columns or relationships. If the database model dependency is unavailable, investigate the available local Maven dependencies, source repositories and schema definitions before marking anything as unverified.

### 5. Existing Normal Card Product Caching

Explain the existing caching implementation at a high level:

- Existing Redis service.
- Existing cache keys.
- DTO structure.
- Data retrieval mechanism.
- Cache refresh mechanism.
- TTL configuration.
- Cache hit and miss behavior.

Clearly distinguish which implementation patterns can be referenced and which normal-flow components must not be reused.

### 6. Proposed CPL Expansion Caching Architecture

Provide one concrete recommended implementation approach.

Document:

- Independent expansion Redis service.
- Expansion-specific DTOs.
- Expansion-specific utility/helper classes.
- Independent cache key structure.
- Cache initialization.
- Cache retrieval.
- Cache hit handling.
- Cache miss handling.
- Database fallback.
- Serialization and deserialization.
- Exception handling.
- Integration with the existing filter API.

Include a Mermaid architecture diagram and sequence diagrams for:

1. Cache hit.
2. Cache miss.
3. Redis unavailable.
4. Cache refresh or invalidation.

Explain how the expansion caching implementation will remain functional even after the normal Card Product flow is removed.

### 7. Final Cache Strategy Decision

Previous analysis discussed two possible approaches:

- Cache the complete expansion dataset and apply filters in memory.
- Cache individual filtered responses using filter-based cache keys.

Revisit both approaches using the actual repository implementation and Jira acceptance criteria.

Compare them based on:

- Existing filtering behavior.
- Database call reduction.
- Cache key requirements.
- Memory consumption.
- Serialization overhead.
- Cache invalidation complexity.
- Data consistency.
- Maintainability.
- Jira acceptance criteria compliance.

Recommend one concrete approach with supporting technical evidence.

If the Jira acceptance criteria explicitly require filter-based cache keys, do not recommend a conflicting implementation without clearly documenting the deviation and required approval.

Avoid presenting two competing approaches as the final implementation plan.

### 8. Proposed Expansion DTO Design

Provide the proposed DTO hierarchy based on the actual expansion entity relationships.

Document:

- DTO class names.
- Required fields.
- Nested DTO relationships.
- Entity-to-DTO mapping.
- Required lazy-loaded relationships.
- Serialization compatibility.
- Circular reference prevention.
- Handling of version-related information.

Explain how the DTO structure preserves existing filtering behavior and the GraphQL response.

Include a Mermaid class diagram.

Do not reuse normal Card Product DTOs.

### 9. Cache Key, TTL and Refresh Strategy

Provide a concrete recommendation for:

- Cache key naming convention.
- Cache key generation.
- Cache value structure.
- TTL configuration.
- Cache refresh mechanism.
- Cache invalidation triggers.
- Data consistency.
- Handling expansion data changes.
- Handling Redis failures.

Investigate the actual expansion create, update and delete operations to identify relevant invalidation points.

Clearly distinguish existing repository behavior from newly proposed functionality.

Do not introduce additional schedulers, endpoints or cross-service changes unless they are necessary for the Jira scope and supported by the analysis.

### 10. Exact Implementation Changes

Prepare a detailed implementation matrix.

| Repository | Class/File | New or Existing | Method | Proposed Change | Reason |

Include:

- New classes to create.
- Existing classes to modify.
- Configuration changes.
- Cache constants.
- DTO mappings.
- Service integration.
- Required test classes.

Use actual repository paths and package names for existing files. Clearly label names and paths for proposed new files.

Provide method-level pseudocode where necessary to explain the implementation.

Do not modify application source code.

### 11. Impact Analysis

Verify the impact on:

- Existing CPL Expansion filtering.
- Product-line filtering.
- Lifecycle filtering.
- Search functionality.
- Facet calculations.
- Version selection.
- Existing GraphQL response.
- Ordering and duplicate handling.
- Existing normal Card Product flow.
- Other consumers of the expansion data.
- Database consistency.

Identify any risk of functional deviation or data inconsistency in the expansion flow.

Keep unrelated APIs outside the implementation scope.

### 12. Testing and Performance Validation

Provide a concrete testing strategy covering:

- Unit testing.
- Component testing.
- Integration testing.
- Cache hit and miss scenarios.
- Cache expiry and invalidation.
- Redis failure and database fallback.
- Existing filtering regression testing.
- DTO serialization and deserialization.
- Response comparison before and after caching.
- Database call count comparison.
- API response time comparison.
- Dev environment validation.

Use measurable acceptance criteria wherever available.

Do not invent performance improvement percentages or claim tests have already passed.

### 13. Implementation Sequence

Provide the recommended implementation order, starting only after architecture approval.

For each step, explain:

- What needs to be implemented.
- Dependencies.
- Expected outcome.
- Validation required.

Keep the implementation limited to CPLCONFIG-38394.

### 14. Risks, Dependencies and Pending Decisions

Classify findings into:

- Verified from repository.
- Proposed technical decision.
- Requires architecture approval.
- Genuine blocker or unavailable information.

Resolve technical questions through repository investigation wherever possible.

Do not generate unnecessary questions for Naveena, Rajesh or Aravind.

Only include questions that cannot be resolved through repository analysis or that require an architectural or business decision.

### 15. Architecture Review and Approval

Provide a concise summary for Naveena, Rajesh and Aravind covering:

- Current problem.
- Recommended solution.
- Expansion table connectivity.
- Proposed caching architecture.
- Why the solution is independent.
- Functional impact.
- Key technical decisions requiring approval.
- Implementation readiness.

Include the following review details:

- Jira: CPLCONFIG-38394
- Review date: December 16, 2026
- Reviewers: Naveena, Rajesh and Aravind
- Status: Pending Architecture Review
- Implementation status: Not Started

## Important Instructions

- Read and consolidate the existing Sections A, B and C.
- Validate technical findings against the actual repository.
- Remove duplicated and contradictory content.
- Preserve confirmed architectural decisions.
- Provide concrete implementation details instead of generic Redis explanations.
- Give particular importance to expansion database table connectivity.
- Support technical findings with repository file paths, class names and method references.
- Do not fabricate missing information.
- Do not expand the Jira scope.
- Do not modify application source code.
- Do not start implementation.
- Do not claim architectural approval has already been received.
- Keep the document professional, structured and suitable for architecture review.
- Ensure the executive summary is concise enough to present during the mid-sprint review.

Finally, provide a short summary of the generated document, highlighting the recommended implementation approach, unresolved blockers and decisions requiring approval.

The final deliverable should be a standalone technical design document that can be attached directly to CPLCONFIG-38394 for review.
