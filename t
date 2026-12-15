The read-only analysis and implementation plan for CPLCONFIG-37816 are reviewed.

Proceed with implementation, but work incrementally in batches of approximately 25 uncovered GraphQL operations.

Important instructions:

1. Follow the existing src/aft TopHat and Cucumber structure.
2. Use the installed aft-scenario-coverage skill as a checklist for scenario design.
3. Add positive scenarios first, followed by negative and boundary scenarios where applicable.
4. Update application-aft.yml with the required GraphQL queries.
5. Update AppStepDefs.java only when new request-building or response-validation steps are needed.
6. Verify all test data against existing fixtures and schema.
7. Do not invent fixture values or assume unsupported database capabilities.
8. Investigate the DynamoDB-dependent getAllCardCamApprovalData separately.
9. Verify the cardDsgnId/cardStckId argument mismatch before changing it.
10. Do not modify business logic, E2E configurations, Jules configuration, or BVT/PVT tags.
11. Do not make unnecessary POM or Liquibase changes.
12. Preserve all existing 30 passing scenarios.

Implementation approach:

- First implement batch 1.
- Run the functional-tests Maven profile.
- Analyze failures and fix them.
- Report the number of operations and scenarios covered.
- Show the modified files and test results.
- Wait for my review before starting batch 2.

Do not push commits or create a PR without my approval.
