Proceed with the Batch 2 implementation for CPLCONFIG-37816 with the following approved scope:

1. Implement all 21 operations listed in the validated checklist.
2. Report D1–D4 as potential service defects. Do not modify production code to fix them or create assertions that assume incorrect behaviour.
3. Keep the two Datalake operations out of this batch.
4. Preserve all existing 30 AFT scenarios without modification.
5. Add the 21 cddsQueries entries to application-aft.yml.
6. Add only the required "does not contain" step in AppStepDefs.java.
7. Append new scenarios after the existing Batch 1 scenarios.

Before proceeding, first verify the Git branch and inspect the existing 15-file diff. Do not accept or overwrite any unrelated changes. Ensure all changes are on the correct feature branch created from dev2-2027-jan.

Execute positive scenarios first, then negative and boundary scenarios.

Run:
mvn -P functional-tests verify -Dspring.profiles.active=aft

Verify that the existing 80 AFT scenarios and 10 harness tests continue passing.

Update CPLCONFIG-37816-coverage.md with the actual operation coverage and test results.

Do not commit, push or create a PR. Provide a final report of modified files, scenarios executed, passed/failed tests, coverage achieved and any blocked operations.
