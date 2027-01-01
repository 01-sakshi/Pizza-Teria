# Skill: Dependency Migration and Compatibility

## Objective

Analyze, upgrade and validate application dependencies during Java and Spring Boot migrations.

The migration must prevent:

- Incompatible library versions.
- Duplicate dependencies.
- Conflicting transitive dependencies.
- Unsupported Jakarta or Java APIs.
- Runtime class-loading failures.
- Security vulnerabilities.
- Unintended behavior changes.

## 1. Dependency Analysis

Inspect all dependency declarations across:

- Parent POMs.
- Child POMs.
- Maven dependency management.
- Gradle build files.
- Gradle version catalogs.
- Dependency constraints.
- Imported BOMs.
- Internal libraries.
- Annotation processors.
- Test dependencies.
- Build plugins.

Generate a complete dependency tree before migration.

Record:

- Group ID.
- Artifact ID.
- Version.
- Scope.
- Direct or transitive status.
- Dependency source.
- Managed or explicitly overridden status.

Identify duplicate and conflicting dependencies.

## 2. Dependency Compatibility Classification

Classify every dependency into one of the following categories:

| Category | Meaning | Action |
|---|---|---|
| Compatible | Supported by target platform | Retain |
| Requires upgrade | Older version incompatible | Identify supported version |
| Requires replacement | Library or API removed | Find supported alternative |
| Requires code changes | API or package changed | Prepare code migration |
| Unverified | No reliable compatibility evidence | Investigate |
| Not required | No longer used | Propose removal for approval |

Never remove dependencies solely because they appear unused in a single source file.

Check reflection, service loading, runtime configuration and framework auto-configuration.

## 3. Spring Boot BOM Management

Use the selected Spring Boot version's dependency-management BOM as the primary source for managed dependency versions.

For Maven:

- Inspect spring-boot-starter-parent.
- Inspect spring-boot-dependencies.
- Inspect imported BOMs.
- Identify explicit version overrides.

For Gradle:

- Inspect the Spring Boot plugin.
- Inspect dependency-management plugin if used.
- Inspect platform and enforcedPlatform declarations.
- Inspect version catalogs and constraints.

Rules:

1. Prefer Boot-managed versions.
2. Avoid manually pinning managed dependencies.
3. Override versions only when required and justified.
4. Verify compatibility of every override.
5. Do not independently upgrade all dependencies to their latest releases.
6. Preserve compatible internal dependency versions.

## 4. Java 8 → 11 → 17 → 21 → 25

For every Java upgrade, inspect:

- JDK compatibility.
- Removed Java APIs.
- Deprecated APIs.
- Reflection restrictions.
- Module-system restrictions.
- JVM arguments.
- Bytecode compatibility.
- Annotation processors.
- Compiler plugins.
- Testing libraries.
- Runtime libraries.

Verify both build-tool runtime Java and compiler toolchain Java.

## 5. Spring Boot 2.x → 3.x Dependencies

Review:

- Spring Framework 6.
- Hibernate 6.
- Spring Security 6.
- Spring Data.
- Jakarta EE APIs.
- Servlet containers.
- Validation libraries.
- Jackson.
- Database drivers.
- Testing frameworks.
- Spring Cloud release train.

Inspect javax/jakarta conflicts.

Do not globally replace javax packages because Java SE packages remain under javax.

## 6. Spring Boot 3.5 → 4.x Dependency Migration

This is a mandatory major-version compatibility review.

### 6.1 Spring Framework

Verify compatibility with Spring Framework 7.

Inspect direct dependencies on:

- spring-core
- spring-context
- spring-beans
- spring-web
- spring-webmvc
- spring-webflux
- spring-test
- spring-jdbc
- spring-orm
- spring-tx

Do not mix incompatible Spring Framework major versions.

### 6.2 Hibernate ORM

Identify the Hibernate version managed by the selected Boot 4 BOM.

Review:

- Hibernate ORM.
- Hibernate Validator.
- Hibernate Envers.
- Hibernate second-level cache integrations.
- Hibernate custom types.
- Hibernate annotation processors.
- Hibernate dialects.
- Hibernate testing dependencies.

Inspect the transition from hibernate-jpamodelgen to hibernate-processor where applicable.

Verify compatibility of:

- Entity mappings.
- JPQL queries.
- Native queries.
- Custom converters.
- Identifier generators.
- Database dialects.
- Transaction management.
- Schema migration tools.

Do not independently select a Hibernate version without validating it against the selected Boot BOM.

### 6.3 Spring Security

Verify compatibility with the Spring Security generation managed by Boot 4.

Review:

- spring-security-core.
- spring-security-config.
- spring-security-web.
- spring-security-oauth2-client.
- spring-security-oauth2-resource-server.
- spring-security-test.
- Spring Authorization Server integrations.

Check authentication, authorization, JWT, OAuth2 and method-security integrations.

### 6.4 Spring Data

Review:

- Spring Data JPA.
- Spring Data JDBC.
- Spring Data MongoDB.
- Spring Data Redis.
- Spring Data Elasticsearch.
- Spring Data REST.
- Spring Data repositories.

Check repository interfaces, query derivation, custom implementations, auditing, pagination and sorting.

### 6.5 Jakarta EE 11 and Servlet 6.1

Review compatibility of:

- Servlet API.
- Persistence API.
- Validation API.
- Transaction API.
- WebSocket API.
- JAXB.
- JAX-RS.
- Bean Validation.

Verify the servlet container supports Servlet 6.1.

Check embedded and external server deployment separately.

Do not retain incompatible older Jakarta EE dependencies merely because they compile.

### 6.6 Jackson 2 → Jackson 3

Inspect:

- Jackson core.
- Jackson databind.
- Jackson annotations.
- Jackson datatype modules.
- Jackson data formats.
- Custom serializers and deserializers.
- Third-party Jackson integrations.

Review artifact coordinates and package changes.

Jackson 3 uses the tools.jackson namespace for most of its APIs, while jackson-annotations retains its com.fasterxml.jackson.annotation package.

Check libraries that still require Jackson 2.

Where needed, assess the supported Boot 4 Jackson 2 compatibility module as a temporary transition.

Run JSON compatibility tests to verify:

- Field names.
- Null handling.
- Date and time formatting.
- Enum serialization.
- Custom serializers.
- Deserialization behavior.
- API response structure.

### 6.7 Spring Boot Starter Changes

Inspect all Spring Boot starters.

Review:

- Starter renames.
- Starter replacements.
- Starter modularization.
- Removed starters.
- New module dependencies.
- Test starter changes.
- Custom starter compatibility.

Do not assume that a Boot 3 starter has the same artifact structure in Boot 4.

Check official dependency metadata for the exact target release.

### 6.8 Spring Cloud

Spring Cloud must be treated independently from the Spring Boot BOM.

Verify the Spring Cloud release train against the selected Spring Boot 4 version.

Check:

- Spring Cloud Config.
- Spring Cloud Gateway.
- Eureka.
- OpenFeign.
- Circuit breakers.
- Load balancing.
- Distributed tracing.
- Bootstrap configuration.
- Cloud bus integrations.

Do not select a Spring Cloud release solely because it is the latest available.

### 6.9 Messaging and Integration

Review compatibility of:

- Spring Kafka.
- Kafka clients.
- Spring AMQP.
- RabbitMQ clients.
- Spring Integration.
- Redis clients.
- JMS providers.
- Pulsar integrations.

Inspect retry behavior, message serialization, consumers, producers and listener containers.

Verify compatibility of custom message converters and interceptors.

### 6.10 Database Drivers and Persistence Tools

Review:

- PostgreSQL.
- Oracle.
- MySQL.
- SQL Server.
- H2.
- Flyway.
- Liquibase.
- HikariCP.
- JDBC integrations.

Check driver compatibility with the selected Java and Boot versions.

Validate actual database behavior, not only compilation.

### 6.11 Observability and Logging

Review:

- SLF4J.
- Logback.
- Log4j2.
- Micrometer.
- OpenTelemetry.
- Actuator.
- Tracing exporters.
- Monitoring integrations.

Check logging formats, MDC, trace IDs, health indicators and metrics.

### 6.12 Build and Development Plugins

Inspect:

- Maven Compiler Plugin.
- Maven Surefire Plugin.
- Maven Failsafe Plugin.
- Spring Boot Maven Plugin.
- Maven Enforcer Plugin.
- Gradle plugins.
- Annotation processors.
- OpenRewrite plugins.
- JaCoCo.
- SpotBugs and Checkstyle.

Verify plugin compatibility independently of application dependency compatibility.

## 7. Security and Vulnerability Checks

For every migration stage:

- Inspect dependency vulnerabilities.
- Identify end-of-life libraries.
- Identify unsupported versions.
- Review dependency licenses if required.
- Check transitive vulnerabilities.
- Avoid unnecessary dependency overrides.

Do not introduce a known vulnerable dependency simply to satisfy compilation.

## 8. Dependency Upgrade Execution

Follow this process:

1. Generate the original dependency tree.
2. Identify direct and transitive dependencies.
3. Resolve the target platform BOM.
4. Compare source and target dependency versions.
5. Classify incompatibilities.
6. Identify replacements.
7. Prepare dependency changes.
8. Obtain user approval.
9. Update dependencies.
10. Regenerate the dependency tree.
11. Compare dependency changes.
12. Compile and test.
13. Generate a dependency migration report.

## 9. Validation Commands

For Maven, where applicable:

```bash
mvn dependency:tree
mvn dependency:analyze
mvn help:effective-pom
mvn clean verify
```

For Gradle, where applicable:

```bash
./gradlew dependencies
./gradlew dependencyInsight --dependency spring-core
./gradlew dependencyInsight --dependency hibernate-core
./gradlew dependencyInsight --dependency jackson-databind
./gradlew clean build
```

Adapt commands to the actual build system and plugin configuration.

## 10. Success Criteria

Dependency migration is successful only when:

- All required dependencies resolve.
- No unexplained version conflicts remain.
- No incompatible framework versions remain.
- All modules compile.
- Tests pass.
- Runtime integrations work.
- No unresolved critical security issue remains.

## 11. Reporting

Generate a dependency migration report with:

- Original dependency tree.
- Target dependency tree.
- Added dependencies.
- Removed dependencies.
- Upgraded dependencies.
- Replaced dependencies.
- Version overrides.
- Transitive dependency changes.
- Compatibility evidence.
- Security findings.
- Test results.
- Unresolved issues.