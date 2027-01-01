# Stage 6 Migration Report: Java 25

**Date:** 2027-01-01

**Source:** Java 21 / Spring Boot 3.5.16

**Target:** Java 25 / Spring Boot 3.5.16

**Status:** PASS

## Summary

Stage 6 changed the compiler/runtime target from Java 21 to Java 25 while retaining Spring Boot 3.5.16. Compilation, dependency resolution, all tests, application startup, MySQL connection, and a representative REST request succeeded. No application source changes or dependency upgrades were necessary.

## Environment and compatibility

- JDK: Oracle JDK 25.0.4.1 LTS
- JDK path: `C:\Program Files\Java\jdk-25.0.4.1`
- `java -version`: 25.0.4.1
- `javac -version`: 25.0.4.1
- Maven Wrapper: 3.8.1
- Maven runtime verified: Java 25.0.4.1
- Spring Boot: 3.5.16, unchanged
- Spring Boot Maven plugin: inherited 3.5.16
- Maven Compiler Plugin: 3.14.1, inherited

Spring Boot 3.5.16 official system requirements state compatibility through Java 25 and require Maven 3.6.3 or later. The installed Maven 3.8.1 meets that requirement.

## POM change

Updated `pom.xml`:

- `java.version`: `21` → `25`
- `maven.compiler.release`: `21` → `25`

No Maven toolchain was required; Maven runtime and compiler were verified using JDK 25. Spring Boot and managed dependency versions were not changed.

## Java/API and tool compatibility review

- Source scan found no use of JDK-internal APIs, direct reflective-access overrides, `--add-opens`/`--add-exports`, Nashorn, `SecurityManager`, finalizers, `Thread.stop`, or application-defined JVM/GC flags.
- No custom annotation processors, Lombok, MapStruct, or code-generation plugins are configured.
- No dependency changes were indicated by compilation or runtime validation.
- Mockito 5.17.0, Byte Buddy 1.17.8, ASM 9.7.1, JUnit Jupiter 5.12.2, JUnit 4.13.2, Hibernate 6.6.53.Final, and Spring Framework 6.2.19 resolved and operated in the validation runs.
- Existing source/test code was not modified; API and business logic were preserved.

## Dependency validation

`mvnw dependency:tree -Dscope=test` completed successfully. The Spring Boot 3.5.16-managed versions remained unchanged, including:

- Spring Framework 6.2.19
- Spring Data JPA 3.5.13
- Hibernate ORM 6.6.53.Final
- Tomcat 10.1.55
- Jackson 2.21.4
- MySQL Connector/J 9.7.0
- JUnit Jupiter 5.12.2
- Mockito 5.17.0
- Byte Buddy 1.17.8
- ASM 9.7.1

No dependency convergence failure was reported.

## Compilation

`mvnw clean compile` completed successfully.

- Application source files compiled: 43
- Compiler: Maven Compiler Plugin 3.14.1 using `javac --release 25`
- Result: BUILD SUCCESS

## Tests

`mvnw test` completed successfully under JDK 25.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

No tests or test coverage were removed.

## Application startup and runtime behavior

The application started using Java 25.0.4.1 and Spring Boot 3.5.16 on an ephemeral port.

- Embedded Tomcat 10.1.55 started on port 50074.
- Hibernate 6.6.53.Final initialized the persistence unit.
- HikariCP connected successfully to MySQL 8.0.36.
- JPA EntityManagerFactory initialized.
- Spring Data found 11 JPA repository interfaces.
- `Started BackendApplication` was logged; startup completed in 5.955 seconds.
- GET `/items` succeeded and returned the same JSON shape and item values observed in Stage 5 (`value` list and `Count`).

The existing `spring.jpa.open-in-view` warning and Hibernate warning about the Cart entity's missing no-argument constructor remain unchanged from Stage 5.

## Tooling warnings

Maven emitted JDK 25 warnings during dependency/goal execution:

- Jansi called `System.loadLibrary` without explicitly enabled native access.
- A Maven-side Guava 25.1 caller used `sun.misc.Unsafe.objectFieldOffset`, which is terminally deprecated.

These warnings were associated with Maven/wrapper tooling rather than application compilation or Spring application startup. They did not prevent dependency resolution, compilation, tests, startup, database access, or REST behavior. Maven 3.8.1 itself predates JDK 25; consider updating the wrapper in a separately reviewed build-tool change if warnings become errors in a later JDK.

## Comparison with Stage 5

- Java target/runtime changed from 21 to 25.
- Spring Boot and dependency versions remained unchanged.
- Test total remained 10 with zero failures and zero errors.
- MySQL connectivity and Hibernate initialization remained successful.
- Application startup and `/items` JSON behavior remained successful.
- Application source and business logic remained unchanged.

## Stage status

- JDK 25 verified: PASS
- Maven runtime uses JDK 25: PASS
- Compiler release 25: PASS
- Spring Boot remains 3.5.16: PASS
- Dependency resolution: PASS
- Clean compilation: PASS
- Unit and integration/context tests: PASS
- Application startup: PASS
- MySQL interaction: PASS
- REST/runtime behavior: PASS
- Business logic changed: NO
- Spring Boot 4 migration: NOT STARTED

Stage 6 is complete.
