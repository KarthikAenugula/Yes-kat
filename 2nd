Continue working on **CPLCONFIG-38796** using all previous analysis, existing workspace changes, Jira requirements, and the instructions from Rajesh and Navina.

I want you to perform the final implementation and requirement traceability review.

**Important: Do not make any code changes during this review. Do not add tests, commit, push, or discard existing changes.**

### 1. Preserve confirmed decisions

- Class code: Keep existing `080`. Do not change it to `880`.
- Expansion ON/OFF: Preserve the existing routing and legacy Admin Inventory flow.
- Expansion OFF must not incorrectly route through the ProdSbprod export enum.
- Do not modify the existing XLSX download behavior until confirmation.
- Do not change the legacy card SKU mapping until confirmation.
- Keep the legacy card End Date blank until its expected source is confirmed.
- Do not invent a Product Inventory UI consumer or create an integration that is outside the available repositories.

### 2. Verify all Jira acceptance criteria

Recheck every acceptance criterion against:

- Jira story and attached PDF.
- Rajesh's instructions.
- Navina's instructions.
- All three repositories.
- Existing implementation and previous workspace changes.

Verify enum definitions, routing branches, Expansion ON/OFF behavior, deposit restriction, table filtering, sorting, pagination, `all=true` full-dataset retrieval, stable column ordering, permissions and API request mapping.

### 3. Review existing implementation

For every requirement, report:

- Expected behavior.
- Existing implementation.
- Exact repository, file, class and method.
- Whether it is implemented correctly.
- Whether any change is still required.

Do not report something as completed unless you can identify the actual implementation.

### 4. Outstanding clarifications

Keep these four items separate from confirmed requirements:

1. Should the Product Specification option retain the XLSX download alongside the table, or should the table replace it until the separate export story?
2. For legacy card rows, should `cardProdId` or `mktProdCd` be used as the SKU/equivalent product reference?
3. Should the legacy card End Date remain blank, or should it come from the feature configuration termination timestamp?
4. Which application/repository owns the Product Inventory page and consumes `PROD_SBPROD_PROD_INV_VIEW`?

Check the existing conversation, Jira evidence and available code once more before listing these as unanswered. Do not repeat questions already answered.

### 5. Validation

Report the actual results of:

- Backend Maven tests.
- UI tests and previous test results.
- HTTP request mapping tests.
- Git diff and modified files.
- Any remaining DEV gateway, ADFS role mapping and performance validation.

Do not claim DEV validation is complete unless it has actually been performed.

### 6. Final deliverable

Prepare a concise final report with:

1. Jira acceptance criteria coverage.
2. Rajesh and Navina instruction alignment.
3. Implementation completed across all three repositories.
4. Tests and validation results.
5. Confirmed decisions.
6. Outstanding questions and dependencies.
7. Exact changes required after receiving confirmations.
8. Final PR readiness assessment.

Clearly distinguish:
- Backend implementation readiness.
- UI integration readiness.
- Overall Jira story readiness.

**Final instruction:** Be evidence-driven. Do not invent requirements, duplicate completed work, introduce speculative changes or modify working code. Preserve all existing workspace changes.
