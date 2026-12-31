The root cause is confirmed. Before applying the recommended fix, verify the existing PSPS authorization architecture.

Compare the new productSpecificationDataView endpoint with exportFile and other existing inventory endpoints.

Specifically:
1. Confirm whether backend authentication is still enforced when @PreAuthorize is removed.
2. Verify whether gateway authentication and UI role checks are the established authorization pattern for these endpoints.
3. Check whether direct API access is restricted appropriately.
4. Ensure AccessDeniedException and AuthorizationDeniedException are not incorrectly returned as HTTP 500.
5. Do not introduce a new authorization mechanism or weaken existing security controls.

If removing @PreAuthorize is confirmed as the existing approved architecture, implement that consistently and update the OpenAPI documentation and relevant tests.

Otherwise, document the dependency on Rajesh/platform team confirmation.

Do not commit, push or deploy yet.
