# Stage 2 Migration Report: Java 11

**Date:** 2026-12-27  
**Source:** Java 8 / Spring Boot 2.7.18  
**Target:** Java 11 / Spring Boot 2.7.18  
**Status:** PASS

## Summary

Stage 2 upgraded the application compiler/runtime target from Java 8 to Java 11 while keeping Spring Boot at 2.7.18. The migration did not require application source or business-logic changes.

## JDK and Maven environment

- JDK 11 installed: Microsoft Build of OpenJDK 11.0.33.1
- JDK 11 path: `C:\Program Files\Microsoft\jdk-11.0.33.102-hotspot`
- User `JAVA_HOME` updated to the JDK 11 directory
- Maven Wrapper: 3.8.1
- Maven runtime verified: Java 11.0.33.1
- Maven compiler plugin: 3.10.1
- Spring Boot: unchanged at 2.7.18
- No Java 17 migration was performed

## POM changes

Updated `pom.xml`:

- `<java.version>11</java.version>`
- `<maven.compiler.release>11</maven.compiler.release>`

No Maven toolchain file was required because `JAVA_HOME` and the Maven wrapper runtime were both verified to use JDK 11.

## Java 11 compatibility review

### Java EE APIs

- `javax.xml.bind:jaxb-api:2.3.0` remains in the POM.
- No application source import of JAXB was found.
- JAXB runtime classes remain available through transitive Hibernate/Jakarta dependencies.
- The dependency was retained because this stage is limited to Java 11 and premature removal could change runtime behavior.
- No JAX-WS or JAF application usage was found.

### Deprecated or removed APIs

- No `sun.*`, `com.sun.*`, Nashorn, `SecurityManager`, `setAccessible`, `jdk.internal` or `--add-opens` usage was found in application source or startup scripts.
- No source reference to removed Java EE APIs was found outside the retained JAXB dependency declaration.
- No JVM argument or startup script change was required.

### Reflection and modules

- Spring, Hibernate, Byte Buddy and Mockito ran successfully under JDK 11.
- No module-system blocker or illegal reflective-access warning was observed during tests or startup.

### Annotation processors and tests

- No custom annotation processor configuration was found.
- JUnit 4 was preserved.
- JUnit Jupiter 5.8.2 was preserved.
- JUnit Vintage behavior and existing test coverage were not removed.
- Mockito 4.5.1 remained Boot-managed.

## Dependency review

The Spring Boot 2.7.18 dependency set remained unchanged. Key resolved versions:

| Component | Version |
|---|---:|
| Spring Framework | 5.3.31 |
| Spring Data JPA | 2.7.18 |
| Hibernate ORM | 5.6.15.Final |
| Tomcat embedded | 9.0.83 |
| Jackson 2 | 2.13.5 |
| MySQL Connector/J | 8.0.33 |
| JUnit Jupiter | 5.8.2 |
| JUnit 4 | 4.13.2 |
| Mockito | 4.5.1 |

Maven dependency resolution succeeded. No dependency convergence failure or Java 11 incompatibility was identified.

## Validation

### Maven dependency tree

`PASS`: dependency resolution succeeded under JDK 11.

### Clean compilation

`PASS`: `mvnw clean compile` compiled all 43 application source files using Java 11.

### Tests

`PASS`: complete test suite executed under JDK 11.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

All tests pass under JDK 11 and Stage 1 test coverage is preserved.

### Application startup

`PASS`: application started under JDK 11 on an ephemeral port.

Observed startup evidence:

- Running Java: `11.0.33.1`
- Spring Boot: `2.7.18`
- Spring Data found 11 JPA repository interfaces
- HikariCP connected successfully
- Hibernate `5.6.15.Final` initialized
- MySQL 8 dialect resolved
- JPA `EntityManagerFactory` initialized
- Embedded Tomcat started on port `56635`
- `Started BackendApplication` logged successfully in 3.542 seconds

## Comparison with baseline and Stage 1

- Baseline database/context failure was resolved before and remained resolved in Stage 2.
- Stage 1 circular bean issue remains resolved by `UserDataService` and no regression was observed.
- Stage 1 test count: 10 tests, 0 failures, 0 errors.
- Stage 2 test count: 10 tests, 0 failures, 0 errors.
- No migration-introduced test failure was identified.
- No application business logic was changed.

## Remaining risk

- JDK 11 is not the final Java target; Java 17 remains a later migration stage.
- Spring Boot remains 2.7.18 and Jakarta migration remains deferred.
- JPA, transaction and JAXB compatibility changes remain for later stages.
- `spring.jpa.open-in-view=true` warning is unchanged and not introduced by Java 11.

## Stage status

- JDK 11 installation: PASS
- Maven runtime uses JDK 11: PASS
- Compiler release 11: PASS
- Spring Boot remains 2.7.18: PASS
- Dependency resolution: PASS
- Clean compilation: PASS
- Unit tests: PASS
- Integration/context tests: PASS
- Application startup: PASS
- Business logic changed: NO
- Java 17 migration: NOT STARTED

Stage 2 is complete.
