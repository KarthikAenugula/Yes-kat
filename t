We have completed the Batch 2 analysis for CPLCONFIG-37816.

Now prepare for implementation, but do not modify any files yet.

First:
1. Validate the 21 operations against the actual seed SQL data.
2. Pay special attention to items 11, 12 and 17–20.
3. Verify GraphQL schema arguments against resolver and repository signatures.
4. Identify expected positive and negative scenarios.
5. Reuse existing generic AFT steps.
6. Preserve all existing 30 scenarios.
7. Do not modify production Java code, POM, Jules configuration or Liquibase.
8. Keep the 7 missing-table dependencies and DynamoDB issue separate.
9. Identify any potential service defects rather than writing assertions for incorrect service behaviour.

Provide a final implementation checklist and wait for my approval before editing files.
