# Baseline project analysis
You are operating as the Java Migration Agent.

I want to migrate my existing enterprise Java Spring Boot application from Java 8 and Spring Boot 2.3.9.RELEASE to Java 25 and Spring Boot 4.x.

Before making any changes, perform a complete read-only analysis of the application.

Follow the instructions in:
- .github/agents/java-migration.agent.md
- .github/skills/project-analysis/SKILL.md
- .github/skills/java-upgrade/SKILL.md
- .github/skills/spring-boot-upgrade/SKILL.md
- .github/skills/dependency-migration/SKILL.md
- .github/skills/migration-validation/SKILL.md
- docs/compatibility-matrix.md
- migration/config/migration.yml

Tasks:

1. Identify the complete project structure and all Maven modules.
2. Identify Java, Spring Boot, Spring Framework, Hibernate and Spring Security versions.
3. Analyze all POM files and dependency management.
4. Identify outdated, deprecated and incompatible dependencies.
5. Identify JUnit 4 and JUnit 5 usage.
6. Identify javax and jakarta imports.
7. Identify Spring Security configurations.
8. Identify database, JPA, Kafka, Redis and external integrations.
9. Inspect application.properties and application.yml files.
10. Inspect Maven plugins, annotation processors and compiler configuration.
11. Inspect Dockerfiles, Kubernetes manifests and CI/CD pipelines.
12. Identify deprecated Java APIs and framework APIs.
13. Identify dependencies that may not support Java 25 or Spring Boot 4.
14. Identify custom code that may require migration.
15. Identify existing compilation and test failures.

Important:

- Do not modify any application source code.
- Do not modify any POM files.
- Do not upgrade dependencies.
- Do not execute destructive operations.
- Inspect the Git working tree and preserve existing user changes.
- Do not assume existing failures are caused by migration.

Deliverables:

A. Current application architecture report.
B. Complete dependency inventory.
C. Existing compilation and test status.
D. Java compatibility report.
E. Spring Boot compatibility report.
F. Risk assessment.
G. Proposed file-by-file migration plan.
H. List of dependencies requiring replacement or upgrade.
I. Required JDK installations and build-tool configuration.
J. Estimated complexity and major blockers for each migration stage.

Save the report under migration/reports/baseline-analysis.md.

After completing the analysis, STOP.

Do not start the migration until I review and approve the baseline report.

# Upgrade Spring Boot 2.3.9 to 2.7.18

Start migration Stage 1.

Source:
- Java 8
- Spring Boot 2.3.9.RELEASE

Target:
- Java 8
- Spring Boot 2.7.18

Use the migration plan and baseline report generated in the previous stage.

Follow the spring-boot-upgrade and dependency-migration skills.

Tasks:

1. Verify Spring Boot 2.7.18 compatibility.
2. Analyze the Spring Boot 2.3 to 2.7 migration guide.
3. Identify deprecated APIs and configuration properties.
4. Review Spring Framework 5.2 to 5.3 changes.
5. Review Hibernate and Spring Data compatibility.
6. Review Spring Security compatibility.
7. Review Maven plugin compatibility.
8. Review all third-party dependencies.
9. Prepare the required POM and source-code changes.
10. Identify any required application configuration changes.
11. Prepare a migration plan before editing.

Important:

- Keep Java version at 8.
- Do not introduce Jakarta EE migration changes prematurely.
- Preserve JUnit 4 tests and existing test execution behavior.
- Do not remove existing dependencies or tests without justification.
- Use Spring Boot dependency management wherever possible.
- Do not modify business logic.
- Do not overwrite unrelated changes.

First present the migration plan and expected file changes.

Wait for my approval before implementing.

After approval:

- Perform the upgrade.
- Compile the complete application.
- Execute unit tests and integration tests.
- Validate application startup.
- Compare results against the baseline.
- Generate migration/reports/stage-1-spring-boot-27.md.

Stop after completing Stage 1. Do not start Java 11 migration automatically.

# Upgrade Java 8 to Java 11

Start migration Stage 2.

Source:
- Java 8
- Spring Boot 2.7.18

Target:
- Java 11
- Spring Boot 2.7.18

Tasks:

1. Verify JDK 11 installation.
2. Verify Maven is using the intended JDK.
3. Review Maven compiler plugin compatibility.
4. Review Java 8 APIs removed or deprecated in Java 11.
5. Review JAXB, JAX-WS and other Java EE APIs previously supplied by the JDK.
6. Review reflection and module-system compatibility.
7. Review JVM arguments and startup scripts.
8. Review annotation processors and test libraries.
9. Update compiler source and target configuration or Maven toolchains as appropriate.
10. Update incompatible dependencies only when necessary.
11. Compile all modules.
12. Run unit and integration tests.
13. Validate application startup.

Important:

- Keep Spring Boot at 2.7.18.
- Do not change business logic.
- Do not combine this with Java 17 migration.
- Preserve existing test coverage.
- Distinguish pre-existing failures from newly introduced failures.

First present the migration plan and expected file changes.

Wait for my approval before implementation.

After implementation, generate migration/reports/stage-2-java-11.md.

Stop after validation.

# Upgrade Java 8 to Java 11

Start migration Stage 2.

Source:
- Java 8
- Spring Boot 2.7.18

Target:
- Java 11
- Spring Boot 2.7.18

Tasks:

1. Verify JDK 11 installation.
2. Verify Maven is using the intended JDK.
3. Review Maven compiler plugin compatibility.
4. Review Java 8 APIs removed or deprecated in Java 11.
5. Review JAXB, JAX-WS and other Java EE APIs previously supplied by the JDK.
6. Review reflection and module-system compatibility.
7. Review JVM arguments and startup scripts.
8. Review annotation processors and test libraries.
9. Update compiler source and target configuration or Maven toolchains as appropriate.
10. Update incompatible dependencies only when necessary.
11. Compile all modules.
12. Run unit and integration tests.
13. Validate application startup.

Important:

- Keep Spring Boot at 2.7.18.
- Do not change business logic.
- Do not combine this with Java 17 migration.
- Preserve existing test coverage.
- Distinguish pre-existing failures from newly introduced failures.

First present the migration plan and expected file changes.

Wait for my approval before implementation.

After implementation, generate migration/reports/stage-2-java-11.md.

Stop after validation.

# Upgrade Java 11 to Java 17

Start migration Stage 3.

Source:
- Java 11
- Spring Boot 2.7.18

Target:
- Java 17
- Spring Boot 2.7.18

Tasks:

1. Verify JDK 17 installation.
2. Verify Maven and compiler toolchain configuration.
3. Inspect Java 11 to Java 17 compatibility.
4. Identify removed, deprecated and restricted APIs.
5. Review reflection and strong encapsulation changes.
6. Review JVM arguments and garbage collector configuration.
7. Review annotation processors.
8. Review third-party library compatibility.
9. Review Maven plugin compatibility.
10. Update Java compiler configuration.
11. Update incompatible dependencies only when necessary.
12. Compile all modules.
13. Run unit and integration tests.
14. Validate application startup.

Important:

- Keep Spring Boot at 2.7.18.
- Do not upgrade to Spring Boot 3 yet.
- Do not introduce unrelated refactoring.
- Preserve business logic and test coverage.

First present the migration plan and expected changes.

Wait for my approval before implementation.

Generate migration/reports/stage-3-java-17.md after successful validation.

Stop after completing this stage.

# Upgrade Spring Boot 2.7 to 3.5

Start migration Stage 4.

Source:
- Java 17
- Spring Boot 2.7.18

Target:
- Java 17
- Latest stable compatible Spring Boot 3.5.x release.

Tasks:

1. Resolve the exact stable Spring Boot 3.5.x version.
2. Verify Java 17 compatibility.
3. Verify Maven and plugin compatibility.
4. Review the official Spring Boot 3 migration guide.
5. Review Spring Framework 6 changes.
6. Review javax to jakarta migration.
7. Review Hibernate 5 to Hibernate 6 changes.
8. Review Spring Security 5 to Spring Security 6 changes.
9. Review Spring Data compatibility.
10. Review Jackson compatibility.
11. Review Servlet container compatibility.
12. Review database drivers and integrations.
13. Review Spring Cloud compatibility, if present.
14. Review application configuration properties.
15. Identify removed and deprecated APIs.
16. Identify all dependencies requiring upgrades or replacements.

Special attention:

- Do not globally replace every javax import.
- Preserve Java SE javax packages.
- Inspect JPA entity mappings and custom Hibernate types.
- Inspect SecurityFilterChain and authentication configuration.
- Preserve REST API contracts.
- Preserve JSON serialization behavior.
- Preserve database schema and transaction behavior.
- Preserve existing tests.

Prepare a detailed file-by-file migration plan.

Wait for my approval before implementation.

After approval:

1. Apply the required migration.
2. Update dependencies using the Spring Boot BOM.
3. Update source code and configuration.
4. Compile all modules.
5. Execute unit tests.
6. Execute integration tests.
7. Validate application startup.
8. Validate database interactions.
9. Validate security behavior.
10. Validate REST API behavior.

Generate migration/reports/stage-4-spring-boot-35.md.

Stop after validation. Do not start Java 21 migration automatically.

# Upgrade Java 17 to Java 21

Start migration Stage 5.

Source:
- Java 17
- Spring Boot 3.5.x

Target:
- Java 21
- Same Spring Boot 3.5.x version.

Tasks:

1. Verify JDK 21 installation.
2. Verify Maven and compiler toolchain configuration.
3. Review Java 17 to Java 21 compatibility.
4. Review removed and deprecated APIs.
5. Review JVM arguments and runtime behavior.
6. Review third-party dependencies.
7. Review annotation processors.
8. Review testing libraries.
9. Update compiler configuration.
10. Update incompatible dependencies only when required.
11. Compile all modules.
12. Run unit and integration tests.
13. Validate application startup.

Important:

- Do not upgrade Spring Boot.
- Do not introduce unrelated refactoring.
- Preserve existing business logic and API behavior.

Prepare a migration plan and wait for my approval before implementation.

Generate migration/reports/stage-5-java-21.md.

Stop after successful validation.

# Upgrade Java 21 to Java 25

Start migration Stage 6.

Source:
- Java 21
- Spring Boot 3.5.x

Target:
- Java 25
- Same Spring Boot 3.5.x version.

Tasks:

1. Verify JDK 25 installation.
2. Verify Maven runtime and compiler toolchain.
3. Review Java 21 to Java 25 compatibility.
4. Inspect deprecated and removed Java APIs.
5. Inspect JVM flags and startup configuration.
6. Inspect annotation processor compatibility.
7. Inspect bytecode generation libraries.
8. Inspect code-generation tools.
9. Inspect testing framework compatibility.
10. Inspect third-party library compatibility.
11. Update Maven compiler configuration.
12. Update incompatible dependencies only when necessary.
13. Compile all modules.
14. Run unit tests and integration tests.
15. Validate application startup.
16. Validate runtime behavior.

Important:

- Keep Spring Boot at the existing 3.5.x version.
- Do not upgrade to Boot 4 in this stage.
- Do not introduce unrelated code changes.
- Preserve API contracts and business logic.

Prepare the migration plan and wait for approval.

Generate migration/reports/stage-6-java-25.md.

Stop after validation.

# Upgrade Spring Boot 3.5 to 4.x

Start migration Stage 7: Spring Boot 4 migration.

Source:
- Java 25
- Latest validated Spring Boot 3.5.x version.

Target:
- Java 25
- Latest stable compatible Spring Boot 4.x release.

Use:
- .github/skills/spring-boot-upgrade/SKILL.md
- .github/skills/dependency-migration/SKILL.md
- docs/compatibility-matrix.md
- migration/config/migration.yml

PHASE 1: COMPATIBILITY ANALYSIS

1. Resolve the exact stable Spring Boot 4.x version.
2. Verify Java 25 compatibility.
3. Verify Maven and build plugin requirements.
4. Verify Spring Framework 7 compatibility.
5. Verify Jakarta EE 11 and Servlet 6.1 compatibility.
6. Verify Hibernate compatibility.
7. Verify Spring Security compatibility.
8. Verify Spring Data compatibility.
9. Verify Jackson 3 migration requirements.
10. Review Spring Boot starter modularization.
11. Review configuration property changes.
12. Review deprecated and removed APIs.
13. Review Spring Cloud compatibility, if applicable.
14. Review database, Kafka, Redis and external integrations.
15. Identify third-party libraries that do not support Boot 4.

PHASE 2: MIGRATION PLANNING

Prepare a detailed report containing:

- Dependencies to upgrade.
- Dependencies to replace.
- Dependencies to remove.
- Starter changes.
- Package and import changes.
- Hibernate changes.
- Spring Security changes.
- Jackson changes.
- Configuration changes.
- Build plugin changes.
- Source-code changes.
- Potential runtime risks.

Map every required change to the affected source files.

Do not implement changes during this phase.

Wait for my approval.

PHASE 3: IMPLEMENTATION

After approval:

1. Update Spring Boot version.
2. Update dependency management.
3. Migrate affected starters.
4. Migrate incompatible dependencies.
5. Perform required Jackson migration.
6. Update Hibernate and persistence code.
7. Update Spring Security configuration.
8. Update application properties and YAML files.
9. Update incompatible framework APIs.
10. Update Maven plugins.
11. Review all generated changes.

Use the official migration guide and verified OpenRewrite recipes where appropriate.

Do not blindly replace dependencies or imports.

PHASE 4: VALIDATION

1. Generate the updated dependency tree.
2. Check dependency conflicts.
3. Compile all Maven modules.
4. Run all unit tests.
5. Run all integration tests.
6. Validate application startup.
7. Validate REST APIs.
8. Validate JSON serialization and deserialization.
9. Validate authentication and authorization.
10. Validate database operations.
11. Validate Kafka and Redis integrations.
12. Validate Actuator and health endpoints.
13. Validate logging and monitoring.
14. Compare behavior against the Java 25 + Boot 3.5 baseline.

PHASE 5: REPORTING

Generate migration/reports/stage-7-spring-boot-4.md.

Include:

- Exact Spring Boot 4.x version.
- Java version.
- Spring Framework version.
- Hibernate version.
- Spring Security version.
- Jackson version.
- Dependency changes.
- Starter changes.
- Configuration changes.
- Source-code changes.
- Build results.
- Unit and integration test results.
- Runtime validation results.
- Remaining issues.

Do not declare the migration successful if critical tests, integrations or runtime validation remain incomplete.

Stop after generating the final report.