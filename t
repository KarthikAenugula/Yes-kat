We have already spent sufficient time reviewing CPLCONFIG-38804. I don't want another round of reviews or repeated verification prompts.

Perform ONE comprehensive verification of the entire change set and proceed with DEV deployment.

Requirements:

1. Verify the correct repository, current branch and remote. Resolve the discrepancy between feature/CPLCONFIG-37816 and feature/CPLCONFIG-38804.
2. Verify all intended code, test and configuration changes together.
3. Confirm the Expansion cache has an independent 60-minute TTL and existing Card Product caching remains unchanged.
4. Confirm the DEV deployment trigger and configuration are correct.
5. Ensure POC test files and technical documentation are excluded from commits.
6. Confirm the heap configuration rollback is correct.
7. Run the required build and tests, reusing the already successful 1,052-test result if the source has not changed.
8. Check for accidental changes, sensitive logging or unrelated files.

IMPORTANT:

- Do not repeat reviews already completed.
- Do not ask me to approve each individual verification step.
- Do not modify unrelated files.
- Do not create additional documentation.
- Do not raise a PR yet.

If all checks pass:
- Stage only the intended files.
- Create the necessary commits with meaningful messages.
- Push the correct feature branch to origin.
- Trigger the configured DEV deployment.
- Monitor the deployment until its final status is known.

If a genuine blocker exists, stop and report the exact blocker and recommended correction. Do not push an incorrect branch or deploy an unverified change.

Our priority is to get CPLCONFIG-38804 deployed and validated in DEV. We have not reached that stage yet, so let's complete it.
