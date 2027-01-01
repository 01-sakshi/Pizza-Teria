# Stage 5 Migration Report: Java 21

**Date:** 2026-12-28

**Source:** Java 17 / Spring Boot 3.5.16

**Target:** Java 21 / Spring Boot 3.5.16

**Status:** PASS

## Summary

Stage 5 raised the Java compiler release from 17 to 21 and validated the application with the user's already-installed JDK 21. Spring Boot remained at 3.5.16. No application source changes, dependency upgrades, or business-logic changes were required.

## Environment

- Installed JDK used: Oracle JDK 21.0.12.1
- JDK path: `C:\Program Files\Java\jdk-21.0.12.1`
- `java -version`: 21.0.12.1 LTS
- `javac -version`: 21.0.12.1
- Maven Wrapper: 3.8.1
- Maven runtime verified: Java 21.0.12.1
- Spring Boot: 3.5.16, unchanged
- Maven Compiler Plugin: 3.14.1, inherited from Spring Boot parent

No additional JDK was installed.

## POM change

Updated `pom.xml`:

- `java.version`: `17` → `21`
- `maven.compiler.release`: `17` → `21`

No Maven toolchain configuration was necessary because Maven and `javac` were verified using JDK 21.

## Compatibility review

- No application use of JDK-internal packages, reflection access flags, Nashorn, `SecurityManager`, `Thread.stop`, finalizers, or custom JVM arguments was found.
- No custom annotation processors were configured.
- No annotation processor dependencies required an upgrade.
- JUnit Jupiter 5.12.2, JUnit 4.13.2, Mockito 5.17.0, Byte Buddy 1.17.8, Spring Framework 6.2.19, Hibernate 6.6.53.Final, and Spring Data JPA 3.5.13 resolved and ran successfully on Java 21.
- No dependency version changes were needed; Boot 3.5.16 dependency management stayed intact.

## Dependency validation

`mvnw dependency:tree -Dscope=test` completed successfully under Java 21. Resolved dependency versions match the Stage 4 Spring Boot 3.5.16 BOM, including:

- Spring Framework 6.2.19
- Spring Data JPA 3.5.13
- Hibernate ORM 6.6.53.Final
- Tomcat 10.1.55
- Jackson 2.21.4
- MySQL Connector/J 9.7.0
- JUnit Jupiter 5.12.2
- Mockito 5.17.0

No dependency convergence conflict was reported.

## Compilation

`mvnw clean compile` completed successfully with the Maven Compiler Plugin compiling all 43 application sources using `release 21`.

- Result: BUILD SUCCESS
- Compiled application source files: 43

## Tests

`mvnw test` completed successfully under JDK 21.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

No test coverage was removed and no migration-introduced test failure was identified.

## Application startup and database

The application started using Java 21.0.12.1 and Spring Boot 3.5.16 on an ephemeral port.

- Embedded Tomcat 10.1.55 started on port 56587.
- Hibernate 6.6.53.Final initialized the persistence unit.
- HikariCP connected successfully to MySQL 8.0.36.
- JPA EntityManagerFactory initialized.
- Spring Data found 11 JPA repository interfaces.
- `Started BackendApplication` was logged; startup completed in 5.17 seconds.

The existing `spring.jpa.open-in-view` warning and Cart no-argument-constructor Hibernate warning remain unchanged and were not introduced in this stage.

## REST behavior

A GET request to `/items` succeeded under Java 21. The JSON structure and returned item fields matched the Stage 4 validation response (`value` and `Count`, with the same item field names and values). This is a representative endpoint check, not a complete API contract suite.

## Comparison with Stage 4

- Spring Boot and managed dependency versions: unchanged.
- Java compiler/runtime: 17 → 21.
- Test total: 10 before and after; 0 failures and 0 errors.
- Application startup: successful on both stages.
- `/items` response: same structure and item data in the observed validation request.
- Application source and business logic: unchanged.

## Remaining items

- Java 25 migration is not started.
- Spring Boot 4 migration is not started.
- No Spring Security configuration exists in this application; this stage did not introduce or change security behavior.

## Stage status

- Installed JDK 21 verified: PASS
- Maven uses JDK 21: PASS
- Compiler release 21: PASS
- Spring Boot remains 3.5.16: PASS
- Dependency resolution: PASS
- Clean compilation: PASS
- Unit and integration/context tests: PASS
- MySQL interaction: PASS
- Application startup: PASS
- REST endpoint check: PASS
- Business logic changed: NO
- Java 25 migration: NOT STARTED

Stage 5 is complete.
