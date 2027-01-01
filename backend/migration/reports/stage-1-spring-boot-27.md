# Stage 1 Migration Report: Spring Boot 2.7.18

**Date:** 2026-12-27  
**Source:** Java 8 / Spring Boot 2.3.9.RELEASE  
**Target for Stage 1:** Java 8 / Spring Boot 2.7.18  
**Status:** Stage 1 implementation complete; startup, compile, dependency and test validation passed.

## Summary

Stage 1 upgraded the Maven parent to Spring Boot 2.7.18 while preserving Java source compatibility at `1.8`. No Jakarta EE package changes were introduced and no Java 11 or later migration was performed.

## Validation environment

- Maven Wrapper: 3.8.1
- Java runtime used by Maven: JDK 25.0.4.1
- Java source/target: `1.8`
- Java 8 runtime found: `C:\Program Files\Java\jre1.8.0_503`
- A Java 8 JDK/compiler was not found in `C:\Program Files\Java`; the Stage 1 build was therefore compiled with the active JDK 25 and Maven's `1.8` source/target setting.

## POM changes

- Updated `org.springframework.boot:spring-boot-starter-parent` from `2.3.9.RELEASE` to `2.7.18`.
- Kept `<java.version>1.8</java.version>` unchanged.
- Updated MySQL JDBC coordinates from `mysql:mysql-connector-java` to `com.mysql:mysql-connector-j`.
- Retained `runtime` scope for MySQL.
- Preserved the existing JUnit 4 dependency and Spring Boot test starter configuration.
- No JUnit dependency was removed.
- No source dependency was replaced for Jakarta migration.

## Source changes

### Circular reference compatibility fix

Spring Boot 2.7/Spring Framework 5.3 prohibits circular bean references by default.

The original `UserDaoImpl` was both:

1. A custom Spring `@Service` bean, and
2. Spring Data's conventionally named implementation for `UserDao`.

This caused `UserDaoImpl` to participate in two bean roles and resulted in a circular/ambiguous dependency with Spring Framework 5.3.

To preserve behavior without changing business logic:

- Renamed `UserDaoImpl` to `UserDataService`.
- Retained `@Service`.
- Updated `LoginController` and `RegistrationController` to inject `UserDataService`.
- Left `UserDao` as the Spring Data JPA repository interface.
- Left register, login validation and username-check logic unchanged.

No other Java source migrations were required.

## Dependency results

| Component | Baseline | Stage 1 |
|---|---:|---:|
| Spring Boot | 2.3.9.RELEASE | 2.7.18 |
| Spring Framework | 5.2.13.RELEASE | 5.3.31 |
| Spring Data JPA | 2.3.7.RELEASE | 2.7.18 |
| Spring Data Commons | 2.3.7.RELEASE | 2.7.18 |
| Hibernate ORM | 5.4.28.Final | 5.6.15.Final |
| HikariCP | 3.4.5 | 4.0.3 |
| Tomcat embedded | 9.0.43 | 9.0.83 |
| Jackson 2 | 2.11.4 | 2.13.5 |
| MySQL Connector/J | 8.0.23 | 8.0.33 |
| JUnit Jupiter | 5.6.3 | 5.8.2 |
| JUnit 4 | 4.13.2 | 4.13.2 |
| Mockito | 3.3.3 | 4.5.1 |
| Maven Compiler Plugin | inherited 2.3-era | 3.10.1 inherited by 2.7.18 |

No Spring Security dependency or custom security configuration was present. No Kafka or Redis dependency was present. No configuration property migration was required for properties used by this application.

## Validation

### Maven dependency tree

`PASS`: dependency resolution succeeded. No Maven build-time dependency conflict was reported.

### Complete compilation

`PASS`: `mvnw -q compile` succeeded after the POM and MySQL coordinate update.

### Unit and integration tests

`PASS`: the Stage 1 test suite completed with all test classes loading successfully.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

This differs from the baseline:

- Baseline: the context test failed on MySQL credentials/dialect initialization.
- Stage 1: no database credential failure remained during tests; Spring context, JPA and test startup completed successfully.
- Baseline: Boot 2.3 permitted the custom repository implementation bean behavior.
- Stage 1: circular bean behavior was fixed by renaming the custom service.

The test database behavior and current credential state should still be documented as environment-dependent. The report records the actual result executed, not a guarantee for all external database environments.

## Application startup

`PASS`: an ephemeral-port startup completed successfully. Spring Data found 11 JPA repositories, HikariCP connected, Hibernate 5.6.15 initialized MySQL8Dialect, JPA EntityManagerFactory initialized, embedded Tomcat started on port 57817, and `Started BackendApplication` was logged in 11.492 seconds.

A normal-port startup attempt at port 8080 reached JPA initialization but failed because port 8080 was already occupied. This is an environment/port conflict, not an application startup failure. The ephemeral-port run confirms application startup with the migration changes.

## Configuration review

The following existing properties remain valid and unchanged:

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`
- `spring.jpa.show-sql`
- `spring.jpa.hibernate.ddl-auto`
- `fileStorage`

No deprecated property used by this application was found.

## Risks not changed in Stage 1

- Jakarta migration remains deferred.
- Java remains at source/target 8.
- JPA entities still use `javax.persistence` imports.
- Transaction code still uses `javax.transaction`.
- Hibernate remains Hibernate 5.6, not Hibernate 6.
- Spring Security is not a dependency in this application.
- Database schema management remains `ddl-auto=update`.
- JAXB compatibility remains deferred until the Java 11 stage.
- Jackson remains Jackson 2.

## Existing user changes preserved

The POM already contained user changes for JUnit 4 and test configuration. Those changes were preserved. The existing application-properties credential change and `ItemServiceTest` import cleanup were also preserved.

## Stage status

- POM upgrade: PASS
- Java 8 source compatibility retained: PASS
- Jakarta migration deferred: PASS
- Dependency resolution: PASS
- Application compilation: PASS
- Unit tests: PASS
- Integration/context tests: PASS
- Business logic removed/changed: NONE
- Java 11 migration: NOT STARTED
- Application startup: PASS (ephemeral port)

Stage 1 should be considered complete only after startup output is confirmed and reviewed.

Stage 1 is complete. Java 11 migration is not started.
