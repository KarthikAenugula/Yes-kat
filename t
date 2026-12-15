I need to implement AFT component testing for this microservice based on the reference implementation CPLCONFIG-37816.

First, perform a READ-ONLY analysis. Do not modify any files.

Reference implementation:
card-design-data-service (CPLCONFIG-37816).

Analyze the current repository and report:

1. Java and Photon Boot versions.
2. Total GraphQL queries and mutations.
3. Existing AFT component testing structure under src/aft.
4. Existing TopHat and Cucumber configurations.
5. Maven functional-tests profile.
6. Spring component and testharness profiles.
7. Liquibase configuration and database schema compatibility.
8. Existing Jules configuration and runAFTInJules closure.
9. GraphQL response validation implementation.
10. Missing component test scenarios.

Compare the current repository with CPLCONFIG-37816 and identify which changes are required.

Also verify whether the installed aft-scenario-coverage skill is applicable to this repository.

Important:
- Follow existing TopHat conventions.
- Do not create an E2E structure.
- Do not introduce BVT/PVT tags unless required by the reference and service type.
- Do not change business logic.
- Do not modify any files yet.

Provide a detailed implementation plan with the exact files that need changes. Wait for my approval.
