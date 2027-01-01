# Stage 7 Migration Report: Spring Boot 4.2.1

**Date:** 2027-01-01

**Source:** Java 25 / Spring Boot 3.5.16

**Target:** Java 25 / Spring Boot 4.2.1

**Status:** Active root application migrated and validated; separate legacy `bin/` project remains outside the root reactor.

## Summary

The active root Maven application was upgraded to Spring Boot 4.2.1 while retaining Java 25. Boot 4 modular web/Jackson/test starters replaced the Boot 3 web/test layout. Jakarta entity imports were already in place from Stage 4. The only application test source adjustment was removal of an inherited JUnit 4 runner that caused Boot 4 test discovery to execute Jupiter-only subclasses through JUnit 4. Two database-free unit tests were added for the custom login validation success/rejection paths. Business logic, entity mapping names, datasource settings, API routes, and response fields were preserved.

## Resolved release and compatibility

- Exact stable release: Spring Boot 4.2.1, resolved from Maven Central metadata; stable parent/BOM artifacts were available.
- Java: 25.0.4.1.
- Official Boot 4.2.1 requirements: Java 17 minimum, compatible through Java 27; Maven 3.6.3 or later.
- Maven Wrapper: 3.8.1, running on Java 25.0.4.1; satisfies the Boot requirement.
- Spring Framework: 7.1.1.
- Spring Data BOM: 2026.1.1; Spring Data JPA resolved as 4.2.1.
- Hibernate ORM: 7.4.18.Final.
- Jakarta Persistence: 3.2.0.
- Jakarta Servlet: 6.1.0.
- Embedded Tomcat: 11.0.30.
- Spring Security generation managed by Boot: 7.2.1; the app has no Spring Security dependency/configuration.
- Jackson 3: 3.1.9; Jackson annotations remain `com.fasterxml.jackson.annotation` at 2.21.
- MySQL Connector/J: 26.10.0 (Boot BOM-managed).
- JUnit Jupiter: 6.1.3; explicit JUnit 4 remains 4.13.2.
- Mockito: 5.24.0; Byte Buddy: 1.18.17; ASM: 9.11.1.
- Maven Compiler Plugin: 3.16.0; Maven Surefire Plugin: 3.6.1, managed by the Boot parent.

## Dependency and starter changes

Updated the active root `pom.xml`:

- Parent: Spring Boot 3.5.16 → 4.2.1.
- `spring-boot-starter-web` → `spring-boot-starter-webmvc`.
- Added `spring-boot-starter-jackson` for Boot 4 modular JSON support.
- Replaced generic test starter declaration with `spring-boot-starter-data-jpa-test` and `spring-boot-starter-webmvc-test`.
- Removed a redundant explicit `spring-boot-starter-jackson-test`; the MVC test starter already supplies it transitively.
- Retained `spring-boot-starter-data-jpa`, optional runtime DevTools, Boot-managed `com.mysql:mysql-connector-j`, and explicit JUnit 4 for existing JUnit 4 imports.
- All Spring, Hibernate, Servlet, Jackson, database, test, and Maven plugin versions are managed by the Boot 4.2.1 BOM/parent; no independent overrides were added.
- No Spring Security, Spring Cloud, Kafka, Redis, messaging, Actuator, or external-client dependency was added because none is used by this application.

The final verbose dependency tree showed normal duplicate elimination and Boot BOM mediation; no incompatible version conflict was identified.

## Source and test changes

### Application source

- No application production source edits were required.
- The ten JPA entities already used `jakarta.persistence` imports; entity names, field names, assigned IDs, and mappings were unchanged.
- `OrderDao` already used `jakarta.transaction.Transactional`; native query text and transaction annotation were unchanged.
- No global `javax` replacement was performed. No direct Jackson API imports, serializers, deserializers, custom converter, or Boot-internal APIs were found.

### Test source

Updated `src/test/java/com/backend/backend/BackendApplicationTests.java`:

- Removed `@RunWith(SpringRunner.class)` and the corresponding JUnit 4 imports from the shared `@SpringBootTest` base.
- Boot 4/JUnit 6 first reported “No runnable methods” for the JUnit 4 runner inherited by Jupiter-only subclasses. `@SpringBootTest` already integrates Spring with Jupiter, so dropping the redundant runner restored Jupiter discovery without removing or changing test methods.

Added `src/test/java/com/backend/dao/UserDataServiceTest.java`:

- Two mocked-repository tests verify existing custom login validation accepts a matching password and rejects a mismatch.
- These tests use no database and do not alter authentication business logic.

Existing test methods were preserved.

## Configuration and schema

- `src/main/resources/application.properties` was unchanged. Existing datasource URL, username/password keys, `spring.jpa.show-sql`, `spring.jpa.hibernate.ddl-auto=update`, and custom `fileStorage` property were retained.
- No Boot 4 property rename affecting the current properties was found at startup; no properties migrator was needed or retained.
- `src/main/resources/db.sql` was unchanged and was not run as a migration script.
- Schema behavior remains subject to `ddl-auto=update`; runtime validation used the configured local MySQL 8.0.36 database, not an asserted production database.

## Security and integration review

- No Spring Security dependency, `SecurityFilterChain`, OAuth2/JWT, or authorization rule exists. No security starter or filter chain was introduced.
- The app has its own `LoginController`/`UserDataService` authentication flow. A live request with a deliberately nonexistent username was rejected with HTTP 200 and an empty response body, matching the controller’s existing null-return behavior.
- Mocked unit tests cover both accepted and rejected custom credential comparisons. No valid stored account credentials were read or used.
- Authorization is not independently configurable/implemented in this application; there are no Spring Security roles or protected-route rules to validate. No authorization policy was changed.
- Kafka, Redis, Spring Cloud, Actuator/health, tracing, and external integrations are absent and therefore not applicable.

## Compilation and dependencies

- `mvnw clean compile`: PASS; all 43 active root application source files compiled with Java 25 and Maven Compiler Plugin 3.16.0.
- `mvnw dependency:tree -Dscope=test -Dverbose`: PASS; resolved against Boot 4.2.1 BOM, no incompatible mediation conflict identified.
- Root Maven reactor: one active module, `com.backend:backend`.

## Tests

Final `mvnw test` result under JDK 25:

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| `UserDataServiceTest` | 2 | 0 | 0 | 0 |
| **Total** | **12** | **0** | **0** | **0** |

The initial Boot 4 run exposed the inherited JUnit runner issue described above; after the minimal test-base correction, all existing tests and the added authentication tests pass.

## Runtime, database, and API validation

- Boot 4.2.1 application startup: PASS on Java 25.0.4.1.
- Embedded Tomcat 11.0.30 started on an ephemeral port.
- Hibernate 7.4.18 initialized; JPA `EntityManagerFactory` initialized.
- Spring Data discovered 11 JPA repository interfaces.
- HikariCP connected to MySQL 8.0.36.
- GET `/items`: PASS. Returned the same observed Stage 6 shape/values, including `value`, `Count`, `restaurant_id`, `category_id`, and `imageUrl`.
- GET `/restaurant/1`: PASS with the same serialized item shape.
- PUT `/items/16` using its existing values: PASS; response was `true`, and a subsequent GET returned the same persisted fields/values. This exercised Jackson 3 request deserialization without logically changing the record.
- Custom invalid-login request: PASS (rejected as empty response, HTTP 200 per current controller behavior).
- Temporary application servers were stopped after validation.

## Warnings and remaining issues

- Maven 3.8.1/Jansi under Java 25 emits restricted native-access and deprecated Guava `Unsafe.objectFieldOffset` warnings. Builds/tests succeeded. These are build-tool/runtime warnings, not Boot 4 application failures; consider a separately reviewed Maven Wrapper update if they become blocking.
- Mockito 5.24.0 self-attaches Byte Buddy’s agent for inline mocking; Java 25 warns that dynamic agent loading will be restricted in a future release. Current tests pass. Configure Mockito as an explicit test JVM agent in a future Java/runtime hardening task if needed; this was not required for Stage 7 success.
- Existing Hibernate warning: `Cart` lacks a no-argument constructor; it existed before this migration and did not block startup/tests.
- Existing `spring.jpa.open-in-view` warning remains unchanged.
- `docs/compatibility-matrix.md` was absent from the workspace; official Boot docs and the exact 4.2.1 BOM were used instead.
- `bin/pom.xml` and `bin/src/**` remain a separate legacy Boot 2.3.9/Java 8 copy outside the active root reactor. They were not changed under the approved scope. The repository as a whole therefore still contains that stale standalone artifact; migrate it separately if it is still supported.
- No complete automated REST API contract suite or authorization policy exists. Validation checked representative routes and the existing custom login behavior; it does not claim coverage of every endpoint or a Spring Security policy that is not present.

## Stage Status

- Exact stable Boot 4 target: 4.2.1, PASS
- Java 25 and Maven compatibility: PASS
- Spring Framework 7 / Jakarta EE 11 / Servlet 6.1: PASS at resolved dependency and runtime levels
- Hibernate 7 / Spring Data: PASS for compile, startup, existing queries/tests and MySQL connectivity
- Jackson 3: PASS for representative serialization and deserialization contract checks
- Starter modularization: PASS for MVC, Jackson, JPA and focused test starters
- Security: no Spring Security configured; custom login reject/accept logic covered, authorization N/A
- Dependency tree: PASS
- Compilation: PASS
- Unit/integration tests: PASS (12/12)
- Application startup: PASS
- Database operations: PASS for existing tests and routes on local MySQL 8.0.36
- REST API behavior: PASS for tested endpoints; not exhaustive
- Actuator, Kafka, Redis, Spring Cloud: not applicable (not present)
- Remaining critical blockers in active root application: NONE identified

Stage 7 is complete for the active root Maven application. The separate legacy `bin/` copy remains a reported out-of-scope item.
