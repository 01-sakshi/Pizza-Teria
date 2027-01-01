
# Java Spring Migration Agent - Repository Instructions

You are working on an enterprise Java migration toolkit.

## General rules

- Preserve existing business logic.
- Prefer small, reviewable changes.
- Never assume a dependency supports a target JDK.
- Never assume a Spring Boot version is compatible.
- Verify compatibility before upgrading.
- Do not remove existing tests.
- Do not modify secrets.
- Do not commit automatically.

## Migration rules

- Analyse before modifying.
- Create a migration plan before execution.
- Upgrade in controlled stages.
- Keep Java and Spring Boot migration tasks distinguishable.
- Use OpenRewrite for supported transformations.
- Use AI reasoning for unresolved migration issues.
- Validate after every migration stage.

## Build rules

Detect Maven or Gradle automatically.

Prefer:
- ./mvnw
- ./gradlew

Use the project's existing build conventions.

## Reporting

Maintain:
- project-analysis.md
- migration-plan.md
- dependency-report.md
- validation-report.md
- migration-report.md

Every migration change must be traceable.

## Safety

Never execute destructive database commands.

Never modify production infrastructure.

Request approval before high-impact changes.
