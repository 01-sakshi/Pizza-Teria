
---
name: migration-validation
description: Execute build, compilation, unit, integration, security and application startup validation after Java and Spring Boot migration.
---

# Migration Validation Skill

## Mandatory validation

### 1. Environment

Check:
- java -version
- mvn -version or gradle -version
- JAVA_HOME
- Build tool wrapper version

### 2. Compilation

Maven:
./mvnw clean compile

Gradle:
./gradlew clean compileJava

### 3. Unit tests

Maven:
./mvnw test

Gradle:
./gradlew test

### 4. Integration tests

Execute the existing integration test suite.

Do not skip tests without explicit justification.

### 5. Dependency validation

Inspect the dependency tree.

Check for:
- Dependency convergence problems.
- Duplicate dependencies.
- Vulnerable libraries.
- Unsupported libraries.

### 6. Application startup

Start the application using its existing supported startup method.

Check:
- Application context.
- Database connectivity.
- Bean creation.
- Configuration binding.
- Security initialization.
- Messaging connectivity.

Never use production credentials.

### 7. Regression validation

Compare:
- REST API contracts.
- Database mappings.
- Transaction behavior.
- Authentication and authorization.
- Serialization and deserialization.
- Messaging contracts.

## Final status

Classify each check as:

PASS
FAIL
BLOCKED
NOT EXECUTED

Never mark an unexecuted check as passed.

Generate:

migration/reports/validation-report.md
