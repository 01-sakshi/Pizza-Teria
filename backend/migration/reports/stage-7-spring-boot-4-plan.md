# Stage 7 Compatibility Analysis and Migration Plan

**Analysis date:** 2027-01-01  
**Phase:** 1 compatibility analysis and Phase 2 planning only  
**Status:** Awaiting user approval; no application or POM implementation changes made.

## Executive Summary

The active root application is on Java 25 and Spring Boot 3.5.16. Maven Central metadata resolves **Spring Boot 4.2.1** as the latest stable 4.x release; its parent POM is available. The official Boot 4.2.1 requirements support Java 25 and Maven 3.8.1. The selected BOM manages Spring Framework 7.1.1, Hibernate 7.4.18.Final, Spring Security 7.2.1, Spring Data BOM 2026.1.1, Jackson 3.1.9, Jakarta Persistence 3.2.0 and Servlet 6.1.0.

The application uses Spring MVC, Spring Data JPA, Hibernate and MySQL. It has no Spring Security dependency/configuration, Spring Cloud, Kafka, Redis, Actuator, custom Jackson mapper, custom Hibernate type, annotation processor or code generator. The principal expected implementation changes are the Boot parent, the Boot 4 modular web/Jackson/test starter layout, and tests for preserving API JSON and database query behavior.

The requested `docs/compatibility-matrix.md` is not present in the workspace. Compatibility values below were therefore resolved directly from Maven Central’s Boot 4.2.1 BOM and the official Spring Boot 4.0 migration guide, 4.1/4.2 release notes, and 4.2.1 system requirements. No replacement matrix file was created.

## Target Resolution and Compatibility Matrix

| Component | Current Stage 6 | Boot 4.2.1 target/source of truth | Assessment |
|---|---:|---:|---|
| Java | 25 | Java 17 minimum, supported through Java 27 | Compatible |
| Spring Boot | 3.5.16 | 4.2.1 stable parent/BOM | Available in Maven Central |
| Maven | Wrapper 3.8.1 | 3.6.3 minimum | Compatible; wrapper may still emit existing JDK 25/Jansi warnings |
| Spring Framework | 6.2.19 | 7.1.1 | Framework major upgrade; inspect changed APIs |
| Jakarta EE / Servlet | Jakarta Persistence 3.1, Servlet 6.0 | Jakarta EE 11, Persistence 3.2.0, Servlet 6.1.0 | Existing JPA imports already use `jakarta`; verify implementation mappings and server |
| Embedded server | Tomcat 10.1.55 / Servlet 6.0 | Tomcat 11.0.30 / Servlet 6.1 | BOM-managed compatible server target |
| Hibernate ORM | 6.6.53.Final | 7.4.18.Final | Major ORM upgrade; validate entities, native SQL, transaction and schema behavior |
| Spring Data JPA | 3.5.13 | Spring Data BOM 2026.1.1 | BOM-managed upgrade; verify repository methods/native queries |
| Spring Security | Not present | BOM manages 7.2.1 | Not applicable; do not add security starter or change custom login behavior |
| Jackson | Jackson 2.21.4 | Jackson 3.1.9 (`tools.jackson`); Jackson 2 BOM 2.21.9 retained for compatibility | Migrate auto-configured MVC JSON to Jackson 3; verify response contracts |
| MySQL Connector/J | 9.7.0 | Boot BOM property `mysql.version` 26.10.0 | Update through Boot BOM; verify connector artifact runtime against local MySQL 8.0.36 |
| JUnit Jupiter | 5.12.2 | 6.1.3 | Boot-managed test-engine change; execute all tests |
| JUnit 4 | 4.13.2 explicit | BOM retains 4.13.2 | Preserve for existing JUnit 4 imports/runner until tests prove it can be removed |
| Mockito | 5.17.0 | 5.24.0 | Boot-managed; existing test API usage needs execution/compatibility check |
| Byte Buddy | 1.17.8 | 1.18.17 | Transitive test/runtime bytecode library; verify under JDK 25 |
| Maven Compiler Plugin | 3.14.1 | 3.16.0 managed by selected parent | Boot parent manages; do not separately pin absent a failure |
| Maven Surefire Plugin | Current version inherited by 3.5.16 | 3.6.1 managed by selected parent | Verify Jupiter 6 and JUnit 4 discovery after parent switch |

The Boot 4.2.1 BOM also manages Tomcat/Jackson/JUnit/Mockito and other transitive versions. Implementation should use those managed versions and not independently pin them.

## Project-Specific Findings

### Architecture and modules

- Root `pom.xml` is a single Maven reactor project with no `<modules>` declaration.
- Root artifact is `com.backend:backend`; current root build uses Java 25 and Boot 3.5.16.
- The workspace also contains `bin/pom.xml`, a separate legacy standalone POM still configured for Boot 2.3.9.RELEASE, Java 8 and the old MySQL coordinates. It is not a child of the root reactor and has its own `bin/src` copy. This plan scopes Stage 7 to the active root project; `bin/` is excluded as a stale independent artifact and should not be silently rewritten as part of this migration. If it is a supported runnable product, it needs separate migration scope and validation.

### Persistence and database

- Ten model classes use only `jakarta.persistence.Entity` and `Id`; there are no `@GeneratedValue`, association mappings, converters, `@Type`, embeddables or custom Hibernate types found.
- `OrderDao` uses `jakarta.transaction.Transactional`; there are no Spring Security or servlet imports to migrate.
- Native MySQL query methods appear in `CategoryDao`, `ItemDao`, `OrderDao` and `RestaurantDao`. Preserve their semantics and validate on a non-production MySQL 8 database.
- `spring.jpa.hibernate.ddl-auto=update` is configured. Hibernate 7 startup may issue schema updates; execute startup/test validation only against a controlled, non-production schema. Existing tests perform database reads and include an insert. Do not point validation at production and do not run destructive DDL.
- `src/main/resources/db.sql` is an initialization/schema-data script; do not execute or modify it during compatibility planning.

### Security, integrations and observability

- No Spring Security starter, `SecurityFilterChain`, WebSecurity configuration, OAuth2/JWT integration or method-security annotations were found. `LoginController`/`UserDataService` implement application-level login behavior; it is not Spring Security. Stage 7 must not add Spring Security or alter login/authentication semantics.
- No Spring Cloud, Kafka, Redis, RabbitMQ, messaging, external HTTP client, Actuator, metrics, tracing or logging integrations were found in the active root source/dependencies.
- No Dockerfile, Kubernetes/Helm manifest or CI workflow was found in the root workspace scan.

### Serialization and API contracts

- No direct `ObjectMapper`, custom serializer/deserializer, Jackson annotation or message-converter customization was found.
- Controllers return application model objects directly. The Stage 6 GET `/items` response contains keys including `restaurant_id`, `category_id`, and `imageUrl`; these names and response shape are existing contract, not implementation details to casually normalize.
- Jackson 3 package/artifact changes primarily affect application code that directly uses Jackson APIs. Current source has no such imports, but auto-configured MVC JSON behavior can still change. Add or extend focused response JSON assertions before/with the migration and compare the `/items` payload to Stage 6.

### Configuration

`src/main/resources/application.properties` contains datasource URL/credentials, `spring.jpa.show-sql`, `spring.jpa.hibernate.ddl-auto`, and a custom `fileStorage` property. No YAML files or additional profile configurations were found. No currently configured Boot property was identified from the reviewed Boot 4 changes as requiring a rename. During implementation, use `spring-boot-properties-migrator` only if a real Boot 4 property diagnostic requires it and remove it before completion.

## Dependencies and Starters: Planned Disposition

| Current root dependency | Planned action | Rationale |
|---|---|---|
| `spring-boot-starter-parent` 3.5.16 | Upgrade to 4.2.1 after approval | Target BOM and plugin management source of truth |
| `spring-boot-starter-data-jpa` | Retain Boot 4-managed starter | Boot 4 guide lists it; Hibernate and Spring Data versions will move via BOM |
| `spring-boot-starter-web` | Replace with `spring-boot-starter-webmvc` | Official Boot 4 guide marks old web starter deprecated in favor of the MVC-specific starter |
| No explicit Jackson starter | Add `spring-boot-starter-jackson` | Boot 4 modularization separates JSON support; keep MVC JSON auto-configuration explicit |
| `spring-boot-devtools` | Retain unless validation reveals incompatibility | Current optional runtime dependency; LiveReload is disabled by default/deprecated, but no production dependency on it is known |
| `com.mysql:mysql-connector-j` | Retain coordinate, remove any explicit version (none now); accept selected BOM version 26.10.0 | Direct DB driver remains appropriate and version is centrally managed |
| `junit:junit` | Retain for now | Existing test sources import JUnit 4 `RunWith`, SpringRunner, and `junit.framework.Assert` |
| `spring-boot-starter-test` | Replace with focused `spring-boot-starter-data-jpa-test` and `spring-boot-starter-webmvc-test`; add Jackson test companion if needed for JSON assertions | Boot 4 test infrastructure is modular. Confirm the selected starters’ transitive test engines and preserve all current tests. Do not remove JUnit 4 support without proof it is unused and tests stay covered. |
| `javax.xml.bind:jaxb-api` | No action; it was removed in Stage 4 | Not present in active root POM; do not reintroduce |

**Dependencies to replace:** `spring-boot-starter-web` with `spring-boot-starter-webmvc`; generic test starter with the appropriate Boot 4 MVC/JPA test starters, subject to the selected Boot 4.2.1 published artifacts.  
**Dependencies to add:** Boot 4 Jackson starter; focused MVC/JPA test starters and possibly the Jackson test companion if required by the chosen contract tests.  
**Dependencies to remove:** old web starter and generic test starter only when their required behavior is supplied by the replacement starters; no direct application library is currently proposed for removal.  
**No independent version upgrades:** Spring Framework, Spring Data, Hibernate, Tomcat, MySQL Connector/J, Jackson, JUnit Jupiter, Mockito, Byte Buddy and Maven plugins must follow the Boot 4.2.1 BOM/parent unless validation proves an override necessary.

## File-by-File Migration Plan

| File(s) | Expected Stage 7 action |
|---|---|
| `pom.xml` | Set parent to Boot 4.2.1; keep Java 25; replace web starter; add Jackson starter; replace test starter with focused test starters; retain JPA/devtools/MySQL/JUnit 4 as justified; use Boot-managed plugin and dependency versions. No application source changes in this file. |
| `src/main/java/com/backend/BackendApplication.java` | Compile/review Boot application imports and startup only. The existing annotations are not known to require a package move; no edit planned unless the compiler identifies a real Boot 4 API relocation. |
| `src/main/java/com/backend/model/Admin.java`, `Cart.java`, `Category.java`, `Item.java`, `Location.java`, `Order.java`, `PizzaSize.java`, `PizzaToppings.java`, `Restaurant.java`, `User.java` | Imports are already `jakarta.persistence`; no blanket `javax` conversion. Verify Hibernate 7 entity discovery, field/access strategy, assigned IDs, entity names, table/column mapping and JSON serialization. Edit only if Hibernate 7 reports a concrete mapping issue; preserve field names and entity/table names. |
| `src/main/java/com/backend/dao/OrderDao.java` | Review `jakarta.transaction.Transactional`, `@Modifying`, native insert/query behavior and transaction semantics under Spring Data/Hibernate from the 4.2.1 BOM. No query rewrite unless tests expose an incompatibility. |
| `src/main/java/com/backend/dao/CategoryDao.java`, `CategoryDao2.java`, `ItemDao.java`, `RestaurantDao.java` | Validate native SQL query parsing, result mapping and repository behavior. `CategoryDao2` contains commented native queries; no cleanup planned. |
| `src/main/java/com/backend/dao/AdminDao.java`, `CartDao.java`, `LocationDao.java`, `PizzaSizeDao.java`, `PizzaToppingDao.java`, `UserDao.java` | Validate Spring Data repository interfaces against the 2026.1.1 train; preserve signatures and assigned identifier types. |
| `src/main/java/com/backend/dao/UserDataService.java`, `PizzaSizeService.java`, `PizzaToppingsService.java` | Compile and test as existing Spring services/helpers; no Spring Boot/Security APIs identified that require a planned edit. |
| `src/main/java/com/backend/controller/AdminController.java`, `CartController.java`, `ItemController.java`, `LocationController.java`, `LoginController.java`, `OrderController.java`, `PizzaSizeController.java`, `PizzaToppingsController.java`, `RegistrationController.java`, `RestaurantController.java`, `UserController.java` | Preserve routes, HTTP methods, CORS behavior and response shapes. No direct Boot or Jackson APIs identified. Add/extend tests for representative JSON response keys and status/body behavior; source edits only if a framework API or JSON behavior demonstrably changes. |
| `src/main/java/com/backend/service/AdminService.java`, `ItemService.java`, `LocationService.java`, `OrderService.java`, `RestaurantService.java`, `UserService.java` | Compile and verify service/repository transaction behavior. No direct Boot 4 API migration is currently known. |
| `src/test/java/com/backend/backend/BackendApplicationTests.java` | Preserve context test. Verify test starter wiring, JUnit Jupiter 6 and the legacy `@RunWith(SpringRunner.class)` coexistence; update only if proven necessary. |
| `src/test/java/com/backend/backend/ItemServiceTest.java` | Preserve all existing tests and database test coverage; verify Mockito 5.24/JUnit6 compatibility and the current `MockitoAnnotations.initMocks`/JUnit 4 assertion imports. Do not remove tests to get a green build. |
| `src/test/java/com/backend/backend/RestaurantControllerTest.java` | Preserve existing controller coverage and add JSON/API assertions if needed to catch Jackson 3 response changes. |
| `src/main/resources/application.properties` | Review the existing datasource/JPA keys against 4.2.1 configuration metadata. No changes are currently indicated; keep `ddl-auto=update` behavior unchanged and avoid committing secrets. |
| `src/main/resources/db.sql` | No planned source/schema changes and do not execute during planning. Compare database behavior using controlled integration validation. |
| `migration/reports/stage-7-spring-boot-4.md` | Create only after approved implementation and completed validation. |
| `bin/pom.xml` and `bin/src/**` | Not part of root reactor; they remain a separate stale Boot 2.3.9/Java 8 copy. Excluded from this active-root Stage 7 plan, preserved unchanged, and recorded as a separate-scope risk. |

## Major Runtime and Regression Risks

1. **Jackson 3 JSON contract:** user-facing model serialization may change even without custom Jackson code. Compare representative API JSON, including underscore property names, null/default values and numeric types.
2. **Hibernate 7 and database behavior:** database driver and ORM major versions change. Validate entity schema, assigned IDs, native query result mapping, insert/update behavior and transactions against a non-production MySQL 8 database. Never run validation against production; existing `ddl-auto=update` can alter schema and `ItemServiceTest` inserts data.
3. **Starter modularization:** old web and generic test starter layouts are deprecated/transitioning. Confirm dependencies at the exact 4.2.1 release; don't use classic starters as the final shape unless used temporarily and removed.
4. **JUnit/test support:** JUnit Jupiter moves to 6.1.3 while JUnit 4 source compatibility is present. Ensure all 10 Stage 6 tests still execute; preserve test count/coverage.
5. **Current baseline risk:** Maven Wrapper 3.8.1 emitted JDK 25 Jansi/Guava `Unsafe` warnings at Stage 6. It exceeds Boot 4.2.1's Maven minimum (3.6.3), but assess warning changes. Do not update wrapper unless it is required and approval/scope allows.
6. **Legacy nested POM:** `bin/pom.xml` still represents Boot 2.3.9/Java8 and is outside the root reactor. It remains unmigrated unless separately authorized.
7. **Security:** no Spring Security exists. Preserve the current application-level login behavior; do not add security filters or change access policy during this migration.
8. **Missing local compatibility matrix:** `docs/compatibility-matrix.md` was requested but is absent. This plan records exact official/BOM findings instead; repository compatibility documentation should be added separately if desired.

## Planned Validation After Approval

- Resolve the exact Boot 4.2.1 dependency tree; inspect conflicts and compare to Stage 6 dependency versions.
- Clean-compile all root reactor modules with Java 25; root reactor currently contains one module.
- Execute all unit/integration tests, preserving the 10-test Stage 6 baseline.
- Run application startup against controlled non-production MySQL, with schema-impact review due to `ddl-auto=update`.
- Validate native repository reads/writes and transaction behavior.
- Compare API status, routes and representative `/items` JSON with Stage 6.
- Review JUnit/Jackson changes and any deprecation/configuration diagnostics.
- No Kafka, Redis, Spring Cloud, Actuator, monitoring, or Spring Security integration checks apply because those components are absent.
- Stop at Stage 7 and write `migration/reports/stage-7-spring-boot-4.md`; do not commit or start any further migration automatically.

## Approval Gate

This document is analysis and planning only. No application source, POM, configuration, or database was changed or tested against Boot 4.2.1. **Wait for explicit approval before implementing the Stage 7 plan.**