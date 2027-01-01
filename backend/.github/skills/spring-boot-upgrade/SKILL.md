# Skill: Spring Boot Upgrade

## Objective

Upgrade Spring Boot applications across major and minor versions while preserving existing business functionality, API contracts, database behavior, security and integrations.

This skill covers:

- Spring Boot 2.3.x → 2.7.x
- Spring Boot 2.7.x → 3.5.x
- Spring Boot 3.5.x → 4.x

The Spring Boot 3.5 → 4.x migration must be treated as a separate major-version migration.

## 1. Initial Assessment

Before making changes, identify:

- Current Spring Boot version.
- Current Spring Framework version.
- Java runtime and compiler versions.
- Maven or Gradle configuration.
- All application modules.
- Dependency-management strategy.
- Spring Security version.
- Hibernate and Spring Data versions.
- Servlet container.
- Jackson version.
- Spring Cloud dependencies.
- Kafka, Redis and messaging integrations.
- Custom starters and internal libraries.
- Existing deprecated APIs.
- Existing build and test failures.

Generate and preserve the baseline dependency tree.

## 2. Spring Boot 2.3 → 2.7

### Tasks

1. Resolve the target 2.7 maintenance version.
2. Review Spring Boot 2.7 migration documentation.
3. Inspect deprecated APIs.
4. Review Spring Security changes.
5. Review Spring Data and Hibernate changes.
6. Review configuration properties.
7. Review Maven and Gradle plugins.
8. Update dependencies.
9. Compile and execute tests.
10. Validate application startup.

Do not combine this stage with Java 11 or Java 17 migration.

## 3. Spring Boot 2.7 → 3.5

### Prerequisites

- Java 17 must be available.
- The application must be stable on Spring Boot 2.7.
- Existing deprecated APIs must be identified.
- Third-party libraries must support Spring Framework 6 and Jakarta EE.

### Major Changes to Review

#### 3.1 Java and Framework Requirements

- Spring Boot 3 requires Java 17 or later.
- Spring Framework 6 is the underlying framework generation.
- Review the transition to Jakarta EE APIs.

#### 3.2 javax to jakarta

Inspect Java EE API imports and dependencies.

Examples:

- javax.persistence → jakarta.persistence
- javax.servlet → jakarta.servlet
- javax.validation → jakarta.validation
- javax.transaction → jakarta.transaction

Do not replace all javax imports.

Java SE packages such as javax.sql, javax.crypto and javax.xml must not be blindly migrated.

#### 3.3 Hibernate

- Review Hibernate 5 to Hibernate 6 changes.
- Review dialect configuration.
- Review query behavior.
- Review identifier generation.
- Review custom types and converters.
- Review pagination and sorting.
- Review schema generation.
- Validate transaction behavior.

#### 3.4 Spring Security

- Review SecurityFilterChain configuration.
- Review WebSecurityConfigurerAdapter removal.
- Review authorization rules.
- Review authentication providers.
- Review OAuth2 and JWT configuration.
- Validate CSRF and CORS behavior.

#### 3.5 Configuration

Inspect renamed and removed configuration properties.

Use the properties migrator temporarily if needed and remove it after migration.

## 4. Spring Boot 3.5 → 4.x

### 4.1 Preconditions

Before starting:

1. Upgrade to the latest stable compatible 3.5.x release.
2. Run the complete baseline validation.
3. Resolve existing deprecated APIs.
4. Verify Java 25 compatibility with the selected Boot 4 release.
5. Verify Maven or Gradle compatibility.
6. Resolve the exact stable Boot 4 version.
7. Review the official Boot 4 migration guide for that release.
8. Review dependency compatibility.

Do not proceed if critical baseline failures remain unexplained.

### 4.2 Resolve the Target Version

Use the following approach:

- Find available stable Spring Boot 4.x releases.
- Exclude SNAPSHOT versions.
- Exclude milestone versions.
- Exclude release candidates.
- Verify the release's official system requirements.
- Verify Java compatibility.
- Verify build-tool compatibility.
- Record the exact selected version.

Use the selected release's dependency-management BOM.

Do not assume that the latest version of an individual dependency is compatible with the selected Boot release.

### 4.3 Spring Framework 7

Spring Boot 4 is based on Spring Framework 7.

Inspect:

- Changed APIs.
- Removed APIs.
- Package changes.
- Web MVC and WebFlux behavior.
- Dependency injection and bean configuration.
- Validation behavior.
- HTTP client and message-converter configuration.
- Nullability annotations.
- Custom framework integrations.

Compile and test every affected module.

### 4.4 Jakarta EE 11 and Servlet 6.1

Verify that:

- Servlet APIs are compatible with Servlet 6.1.
- Embedded servers support the required Servlet version.
- External servlet containers are compatible.
- Jakarta dependencies use compatible versions.
- Third-party libraries support the required Jakarta APIs.

Review Undertow and other servlet-container dependencies carefully.

Do not assume a Boot 3-compatible container remains compatible with Boot 4.

### 4.5 Hibernate and Persistence

Review the Hibernate version managed by the selected Boot 4 BOM.

Inspect:

- Hibernate ORM APIs.
- JPA and Jakarta Persistence compatibility.
- Entity mappings.
- Custom Hibernate types.
- Hibernate interceptors and listeners.
- JPQL and native SQL queries.
- Criteria queries.
- Identifier generation.
- Lazy loading.
- Transaction boundaries.
- Schema migration tools.
- Hibernate annotation processing.

Check for renamed or replaced Hibernate artifacts, including the transition from hibernate-jpamodelgen to hibernate-processor where applicable.

Do not override the Hibernate version managed by Spring Boot without a verified compatibility requirement.

Run database integration tests against the actual supported database engine.

### 4.6 Spring Security

Review:

- Spring Security 7 compatibility.
- SecurityFilterChain configuration.
- Authentication providers.
- Authorization rules.
- JWT validation.
- OAuth2 client and resource-server integrations.
- Method-level security.
- CORS and CSRF.
- Password encoding.
- Custom filters.
- Security test utilities.

Preserve existing security behavior.

Any change that weakens authentication, authorization or access control is a critical failure.

### 4.7 Spring Boot Starter Modularization

Review the new module and starter structure.

Examples of changes to investigate:

| Existing dependency | Boot 4 area to review |
|---|---|
| spring-boot-starter-web | spring-boot-starter-webmvc |
| spring-boot-starter-web-services | spring-boot-starter-webservices |
| spring-boot-starter-aop | spring-boot-starter-aspectj |
| spring-boot-starter-oauth2-client | spring-boot-starter-security-oauth2-client |
| spring-boot-starter-oauth2-resource-server | spring-boot-starter-security-oauth2-resource-server |
| spring-boot-starter-oauth2-authorization-server | spring-boot-starter-security-oauth2-authorization-server |

The exact starter availability and migration instructions must be checked against the selected release.

Review whether the application requires classic starters as a temporary migration bridge.

Do not blindly replace dependencies. Determine which modules the application actually uses.

### 4.8 Jackson 2 → Jackson 3

Spring Boot 4 uses Jackson 3 as its preferred JSON implementation.

Inspect:

- ObjectMapper imports.
- JSON serializers and deserializers.
- Custom Jackson modules.
- JSON annotations.
- HTTP message converters.
- JSON configuration properties.
- Third-party libraries requiring Jackson 2.
- JSON API compatibility.

Review the new Jackson package coordinates and property names.

Where Jackson 2 compatibility is temporarily necessary, evaluate the supported spring-boot-jackson2 module.

Do not silently alter the JSON representation returned by existing REST APIs.

Add serialization and deserialization regression tests.

### 4.9 Configuration Properties

Review every configuration file:

- application.properties
- application.yml
- application-{profile}.properties
- application-{profile}.yml
- Environment-specific deployment configuration.

Inspect changes to:

- Management and Actuator properties.
- Spring Session properties.
- MongoDB properties.
- Persistence properties.
- Jackson properties.
- Logging properties.
- HTTP server properties.
- Kafka and messaging properties.

Use spring-boot-properties-migrator temporarily where appropriate.

The migrator must be removed after all reported property changes are resolved.

### 4.10 Web and HTTP Changes

Inspect:

- Spring MVC configuration.
- WebFlux configuration.
- HTTP message converters.
- RestTemplate and RestClient usage.
- WebClient integrations.
- Forwarded headers.
- Servlet filters.
- Multipart handling.
- Error responses.
- External servlet deployment.

Validate existing API request and response behavior.

### 4.11 Messaging and Integrations

Inspect compatibility of:

- Spring Kafka.
- Spring AMQP.
- Spring Rabbit.
- Redis.
- Spring Session.
- Elasticsearch.
- Database drivers.
- Cloud SDKs.
- Internal enterprise libraries.

Review removed or renamed customizers and retry configuration APIs.

Validate serialization, message consumption, message production, retry and dead-letter behavior.

### 4.12 Observability

Validate:

- Actuator endpoints.
- Health indicators.
- Liveness and readiness probes.
- Micrometer metrics.
- Distributed tracing.
- Log formats.
- Correlation IDs.
- Monitoring integrations.

Do not assume existing monitoring dashboards and alerts continue to work unchanged.

## 5. Migration Execution

Follow this order:

1. Resolve exact Boot 4 version.
2. Generate dependency compatibility report.
3. Identify deprecated and removed APIs.
4. Identify starter changes.
5. Identify configuration changes.
6. Identify Jackson changes.
7. Identify servlet and database compatibility issues.
8. Prepare a file-by-file migration plan.
9. Obtain user approval.
10. Upgrade Spring Boot.
11. Update dependencies and configuration.
12. Fix compilation errors.
13. Run unit tests.
14. Run integration tests.
15. Run application startup tests.
16. Validate API and security behavior.
17. Generate migration report.

## 6. OpenRewrite

Use verified OpenRewrite recipes where available.

- Confirm recipe identifiers and versions.
- Confirm the recipe applies to the selected Boot version.
- Apply only the relevant migration recipes.
- Review every generated change.
- Do not use recipes as a substitute for dependency compatibility analysis.

Manual changes must be explained in the migration report.

## 7. Validation Criteria

The upgrade is complete only when:

- All modules compile.
- All critical unit tests pass.
- Integration tests pass.
- Application startup succeeds.
- Database behavior is verified.
- API contracts remain compatible.
- Security behavior is preserved.
- Messaging integrations work.
- Configuration changes are resolved.
- No critical dependency conflicts remain.
- No unresolved critical migration issue remains.

## 8. Reporting

Create a report containing:

- Original and target Boot versions.
- Exact resolved dependency versions.
- Spring Framework version.
- Hibernate version.
- Spring Security version.
- Java version.
- Modified dependencies.
- Changed starters.
- Changed imports.
- Configuration changes.
- Build and test results.
- Runtime validation.
- Known limitations.
- Unresolved issues.

Do not mark the migration successful merely because Maven or Gradle compilation succeeds.