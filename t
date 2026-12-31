We are proceeding with DEV deployment preparation for CPLCONFIG-38804.

The investigation confirms that the 70% DEV heap override was introduced by commit fd684779 and is currently deployed. Both DEV services have experienced exit-137 kills.

Perform the following:

1. Revert only the DEV heap configuration introduced by fd684779, restoring the original JVM default of 25%.

2. Keep the heap configuration rollback separate from the caching implementation.

3. Do not modify the confirmed individual-object caching implementation.

4. Do not modify application logic, Redis configuration, Dockerfile or unrelated infrastructure settings.

5. Verify the final diff carefully:
   - Three intended production Java files.
   - Three corresponding test files.
   - Only the explicitly approved DEV heap configuration rollback.
   - Exclude technical review documentation and POC test files.

6. Run the full Maven package build and relevant tests again.

7. Confirm that the DEV deployment branch will use the restored heap baseline.

8. Provide the exact Git commands for staging only the intended files and the separate heap rollback.

IMPORTANT:
Do not commit, push, create a PR or trigger deployment yet.

Stop after validation and provide the final deployment readiness report for my approval.
