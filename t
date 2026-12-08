Act as a senior full-stack engineer and performance optimization specialist. Help me perform a comprehensive UI and API performance analysis of the CPL Builder application in the DEV1 environment.

### Objective
Identify slow-loading UI pages, slow APIs, duplicate API calls, and unnecessary API calls that impact application performance.

### Scope of analysis

1. Review all CPL Builder UI pages, including Storefront, Product Features, CPL Expansion, Admin pages, and other available modules.
2. Identify APIs contributing to slow page loading.
3. Identify duplicate API calls with identical endpoints, parameters, and payloads.
4. Identify unnecessary API calls that are not required for the current page or functionality.
5. Check whether CPL Expansion APIs are being triggered even when the CPL Expansion feature is disabled.
6. Analyze common API calls, including Communication Center and AMDS. Consider their functional dependencies before recommending any changes.
7. Identify opportunities for caching, conditional API execution, lazy loading, parallel execution, and eliminating redundant requests.
8. Trace problematic API calls to their frontend components and backend services wherever repository access is available.

### Expected output

For each finding, provide:

- Page or module name
- Steps to reproduce
- API endpoint and HTTP method
- API response time
- Number of API calls
- Issue category: Slow API, Duplicate API, or Unnecessary API
- Root cause, if confirmed
- Potential performance impact
- Recommended optimization
- Impacted frontend and backend components
- Priority: High, Medium, or Low
- Screenshot or network evidence reference

Prepare the findings in a structured table suitable for updating the existing Excel App Testing sheet.

Do not modify any code at this stage. Focus only on analysis and recommendations. Do not assume an API is unnecessary without validating its functional dependencies. Clearly distinguish confirmed findings from potential optimization opportunities.

If browser access is unavailable, guide me through collecting the required Chrome DevTools Network data, HAR files, and screenshots for each page.
