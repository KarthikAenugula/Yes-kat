Act as a senior Java Spring Boot developer with expertise in AFT component testing, GraphQL, Maven, GitHub Copilot skills and CI/CD.

### Current status

- The respective microservice repository is already opened in VS Code.
- The required feature branch has already been created.
- I have the `aftskills.zip` file containing the required testing skills.
- We need to implement component testing as per the assigned Jira defect.

Perform the following activities sequentially.

### Step 1: Extract and analyze the skills

- Locate the `aftskills.zip` file.
- Extract the ZIP file into a temporary directory.
- Analyze the complete folder structure.
- Identify all available skills and their respective `SKILL.md` files.
- Identify the specific skill responsible for AFT component testing.
- Read and understand its instructions, dependencies, scripts, templates and prerequisites.
- Do not modify the original skill files.

### Step 2: Configure the component testing skill

- Check the current VS Code and GitHub Copilot Agent Skills configuration.
- Identify the supported skill installation directory.
- Prefer user-level installation so the skill can be reused across multiple microservice repositories, subject to existing project standards.
- Copy the complete required skill folder along with its supporting files.
- Check whether Agent Skills are enabled in VS Code.
- Enable the required configuration if necessary, after informing me.
- Verify that the component testing skill is discoverable by GitHub Copilot.
- Provide the exact skill name and instructions to invoke it.
- Do not overwrite any existing skills or configurations without approval.

### Step 3: Analyze the current microservice

Before implementing any changes, analyze:

- Existing repository structure.
- `pom.xml` and Maven profiles.
- Spring Boot application configurations.
- GraphQL schemas, queries and mutations.
- Controllers, services and repositories.
- Existing unit and integration tests.
- Existing AFT component testing configuration, if available.
- External service and database dependencies.
- Existing Jules and Spinnaker configurations.
- Project-specific testing standards.

Identify whether the current repository is a data service, update service or processing service.

Provide an implementation plan and the list of files that need to be created or modified.

Wait for my approval before making repository code changes.

### Step 4: Execute the component testing skill

After my approval, execute the identified component testing skill by strictly following its `SKILL.md` instructions.

- Generate the required component testing structure under `src/aft`, as applicable.
- Generate the required test runners, feature files, step definitions and supporting configurations according to the skill.
- Cover all applicable GraphQL queries, mutations and API scenarios.
- Include relevant positive, negative, validation, exception and boundary scenarios.
- Reuse existing test utilities and project conventions.
- Avoid duplicate test cases.
- Do not introduce unnecessary dependencies.
- Do not modify existing business logic.
- Do not implement E2E testing as part of this component testing task.

### Step 5: Configure Maven and application profiles

- Review the existing Maven configuration.
- Add or update the `functional-tests` Maven profile only if required.
- Add the required AFT dependencies according to the skill and existing project standards.
- Avoid explicitly defining dependency versions if they are already managed by Photon or the parent POM.
- Review `application-aft.yml` and `application-component.yml`, if applicable.
- Configure the required Spring profile for component testing.
- As discussed in the KT, use the `component` profile instead of `local` where required.
- Identify all required environment variables.
- Do not hardcode credentials, tokens, passwords or environment-specific secrets.
- Do not modify production application configurations unnecessarily.

### Step 6: Validate the generated test cases

- Compare all available GraphQL operations against the generated component test cases.
- Verify the correctness of request payloads, response assertions and test data.
- Identify missing scenarios.
- Verify that test cases are meaningful and do not contain placeholder assertions.
- Review mocks, stubs and external dependency configurations.
- Ensure test cases do not depend unnecessarily on environment-specific data.
- Fix any identified gaps within the Jira defect scope.

### Step 7: Validate environment restrictions

- Identify the applicable testing restrictions based on the service type.
- For update and processing services, ensure restricted test scenarios cannot execute against UAT or production.
- Review any generated BVT or PVT tags and verify their purpose against the existing reference implementation.
- Do not blindly copy environment-specific tags from other services.
- Ensure local test execution does not accidentally connect to UAT or production.
- Do not modify E2E-specific tags or pipeline configurations unless required by this component testing defect.

### Step 8: Execute component tests locally

- Identify the exact Maven command required to execute component tests by inspecting the configured Maven profile and test runner.
- Select the appropriate `functional-tests` Maven profile.
- Configure the required Spring component profile.
- Identify any required Dev Shell authentication or environment variables.
- Compile the application and execute the component test suite.
- Validate against DEV1 and DEV2 wherever applicable and authorized.
- Analyze any failed test cases.
- Differentiate between implementation issues, configuration issues, authentication issues and test data issues.
- Fix genuine test implementation issues.
- Do not skip or disable failing tests just to achieve a successful build.

Provide the actual execution results, including passed, failed and skipped test cases.

### Step 9: Generate the component testing coverage report

Analyze all GraphQL queries, mutations and applicable API operations against the implemented component test cases.

Generate a report containing:

- GraphQL/API operation name.
- Operation type.
- Available test scenarios.
- Positive test scenarios.
- Negative test scenarios.
- Missing scenarios.
- Execution status.
- Coverage status.
- Total available API operations.
- Total covered API operations.
- Total uncovered API operations.
- Overall API operation coverage percentage.

Clearly distinguish API operation coverage from Java code coverage.

Do not claim successful execution or complete coverage without supporting evidence.

### Step 10: Review Jules and Spinnaker readiness

- Review whether Jules is configured to execute the AFT component tests.
- Compare the configuration with the existing reference service, if available.
- Identify any additional configuration required.
- Review base overlay, PVT scripts and evidence JSON only if applicable to this defect.
- Do not make unrelated Spinnaker or deployment changes.
- Do not deploy or trigger remote pipelines without my approval.

As discussed in the KT, Jules execution was successful in the reference implementation, but Spinnaker PVT execution was still failing. Verify the current status rather than assuming that issue has been resolved.

### Step 11: Final review and implementation summary

Review all Git changes and provide:

1. Skill installation location.
2. Installed component testing skill name.
3. Files created.
4. Files modified.
5. Dependencies added or updated.
6. Maven and Spring profile changes.
7. GraphQL/API coverage report.
8. Local test execution results.
9. DEV1 and DEV2 validation results, if applicable.
10. Jules and Spinnaker readiness.
11. Remaining issues and blockers.
12. Recommended next steps.
13. Suggested Git commit message.
14. Suggested PR description.

### Mandatory restrictions

- Strictly follow the instructions provided in the actual component testing skill.
- Follow existing repository coding and testing standards.
- Keep all changes within the assigned Jira defect scope.
- Do not modify existing business functionality.
- Do not implement E2E testing in this task.
- Do not modify unrelated files.
- Do not commit, push, raise a PR or deploy without my approval.
- Do not expose sensitive credentials.
- Do not assume missing configurations.
- Ask me whenever essential information is unavailable.

Start by locating and extracting `aftskills.zip`, identifying the component testing skill, and configuring it in GitHub Copilot. Then analyze the current repository and provide the implementation plan before making code changes.
