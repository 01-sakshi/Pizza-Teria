# Stage 3 Migration Report: Java 17

**Date:** 2026-12-28

**Source:** Java 11 / Spring Boot 2.7.18

**Target:** Java 17 / Spring Boot 2.7.18

**Status:** PASS

## Summary

Stage 3 upgraded the Java compiler target from 11 to 17 and validated the application under JDK 17. Spring Boot remained at 2.7.18. No source, business-logic or dependency changes were required.

## Environment

- JDK: Oracle JDK 17.0.9
- JDK path: `C:\Program Files\Java\jdk-17`
- Maven Wrapper: 3.8.1
- Maven runtime: Java 17.0.9
- Maven Compiler Plugin: 3.10.1
- Spring Boot: 2.7.18, unchanged

## POM changes

Updated `pom.xml`:

- `java.version`: `11` → `17`
- `maven.compiler.release`: `11` → `17`

No Maven toolchain configuration was required because Maven and `javac` were verified under JDK 17.

## Compatibility review

- No Java 11-to-17 source incompatibility was detected.
- No application use of removed JDK APIs, internal JDK packages, Nashorn, `SecurityManager`, reflective `setAccessible`, or `--add-opens` was found.
- No custom annotation processor or processor configuration was present.
- No JVM argument or startup-script change was required.
- Spring Framework 5.3.31, Hibernate 5.6.15.Final, Byte Buddy 1.12.23 and Mockito 4.5.1 resolved and ran successfully under JDK 17.
- The retained JAXB 2.3.0 API and JDK 11-era dependencies did not block compilation or startup.
- Spring Boot 3 and all Jakarta migration work remain deferred.

## Dependency validation

`mvnw dependency:tree -Dscope=test` completed successfully. No dependency conflict or convergence failure was found. Dependency versions remained consistent with Stage 2.

## Compilation

`mvnw clean compile` completed successfully.

- Application source files compiled: 43
- Compiler: Maven Compiler Plugin 3.10.1
- Java release: 17
- Result: BUILD SUCCESS

## Test validation

`mvnw test` completed successfully under JDK 17.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

JUnit 4 and JUnit Jupiter coverage were preserved. No migration-introduced test failure was identified.

## Application startup

Application startup was validated with an ephemeral server port.

Observed:

- Runtime Java: 17.0.9
- Spring Boot: 2.7.18
- Spring Data found 11 JPA repository interfaces
- HikariCP connected successfully
- Hibernate 5.6.15.Final initialized
- MySQL 8 dialect resolved
- JPA EntityManagerFactory initialized
- Embedded Tomcat started on port 51011
- `Started BackendApplication` logged successfully in 3.745 seconds

## Comparison with Stage 2

- Java runtime changed from 11 to 17.
- Spring Boot and dependency versions remained unchanged.
- Test count remained 10 with zero failures and zero errors.
- Compilation, context initialization and application startup remained successful.

## Remaining items

- Spring Boot 3 migration is not started.
- Jakarta package migration is not started.
- Java 21 migration is not started.
- Existing `spring.jpa.open-in-view=true` warning is unchanged.
- No business logic was changed.

## Stage status

- JDK 17 installation: PASS
- Maven uses JDK 17: PASS
- Compiler release 17: PASS
- Spring Boot remains 2.7.18: PASS
- Dependency resolution: PASS
- Clean compilation: PASS
- Unit tests: PASS
- Integration/context tests: PASS
- Application startup: PASS
- Business logic changed: NO
- Spring Boot 3 migration: NOT STARTED

Stage 3 is complete.
