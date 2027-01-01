# Baseline Migration Analysis

**Analysis date:** 2026-12-27  
**Scope:** Read-only baseline analysis; no application or POM changes were made.  
**Current branch:** `migration/java-spring-boot`  
**Source:** Java 8 / Spring Boot 2.3.9.RELEASE  
**Target:** Java 25 / latest stable compatible Spring Boot 4.x

## Executive summary

The application is a small, single-module Maven/Spring Boot monolith with 43 main Java files and 3 test classes. It uses Spring MVC, Spring Data JPA, Hibernate, MySQL, JPA entity mappings and native SQL. No Spring Security dependency or security configuration was found. No Kafka, Redis, messaging, Spring Cloud or external HTTP client integration was found.

The baseline is compilable, but baseline tests are blocked by database credentials/configuration: `mvnw test` executes and compiles the application, then fails because MySQL access for `root` is denied and Hibernate cannot resolve a dialect. The Maven wrapper and build currently run under JDK 25, while the POM still declares Java 8 source compatibility.

## A. Current application architecture

### Build and project structure

- Build system: Maven, with `mvnw.cmd` / Maven Wrapper 0.5.6.
- Wrapper distribution: Apache Maven 3.8.1.
- Maven modules: none; this is a single-module project.
- Root artifact: `com.backend:backend:0.0.1-SNAPSHOT`.
- Packaging: JAR.
- `bin/pom.xml` is a second standalone POM copy/legacy build artifact, not a declared Maven child module. `bin/src/main/resources/application.properties` is empty. The root POM is the active build entry point.
- Main source: `src/main/java/com/backend`.
- Test source: `src/test/java/com/backend/backend`.
- Generated/build output: `target/`.

### Package architecture

- `com.backend.BackendApplication`: Spring Boot entry point.
- `controller`: 12 REST controllers exposing item, cart, order, location, restaurant, login, registration, user, admin, size and topping APIs.
- `service`: service classes containing application operations.
- `dao`: Spring Data JPA repository interfaces plus custom service/implementation classes.
- `model`: JPA entities for users, items, carts, categories, locations, restaurants, orders, pizza sizes/toppings and admins.

### Runtime stack

- Spring MVC REST application using embedded Tomcat 9.
- Spring Data JPA with Hibernate 5.4.28.Final.
- HikariCP connection pool.
- MySQL JDBC 8.0.23.
- `spring.jpa.hibernate.ddl-auto=update`.
- JSON via Jackson 2.11.4.
- Database schema/data setup is represented by `src/main/resources/db.sql`; no migration framework was found.

## B. Complete dependency inventory

### Direct dependencies

| Dependency | Declared version | Scope | Migration classification |
|---|---:|---|---|
| `spring-boot-starter-parent` 2.3.9.RELEASE | 2.3.9.RELEASE | parent | Requires staged upgrade; 2.7.18, 3.5.x, then 4.x |
| `spring-boot-starter-data-jpa` | managed 2.3.9.RELEASE | compile | Retain initially; requires Jakarta/Hibernate/Spring Data migration |
| `spring-boot-starter-web` | managed 2.3.9.RELEASE | compile | Requires upgrade; likely web starter modularization in Boot 4 |
| `spring-boot-devtools` | managed 2.3.9.RELEASE | runtime/optional | Requires compatibility review; do not use production packaging |
| `mysql:mysql-connector-java` | managed 8.0.23 | runtime | Rename/artifact and coordinate review for later Boot/JDBC generations |
| `javax.xml.bind:jaxb-api` 2.3.0 | explicit 2.3.0 | compile | User change currently present; replace or remove only after Jakarta/JAXB usage is confirmed |
| `junit:junit` | managed 4.13.2 | test | Existing mixed JUnit 4/5 setup; retain temporarily only if JUnit 4 tests remain |
| `spring-boot-starter-test` | managed 2.3.9.RELEASE | test | Requires staged upgrade; JUnit Vintage/Mockito changes likely |

The root POM has no explicit Spring Security, Kafka, Redis, Actuator, validation, caching or messaging dependency.

### Key resolved/transitive dependencies

| Component | Resolved baseline |
|---|---:|
| Spring Framework | 5.2.13.RELEASE |
| Spring Data JPA | 2.3.7.RELEASE |
| Hibernate ORM | 5.4.28.Final |
| JPA API | jakarta.persistence 2.2.3 (declared as `jakarta.*` API artifact; source imports remain `javax.persistence`) |
| Transaction API | jakarta.transaction 1.3.3 |
| Tomcat embedded | 9.0.43 |
| Jackson 2 | 2.11.4 |
| JUnit Jupiter | 5.6.3 |
| JUnit 4 | 4.13.2 |
| JUnit Vintage | 5.6.3 |
| Mockito | 3.3.3 |
| MySQL Connector/J | 8.0.23 |
| JAXB API | 2.3.0, plus transitive Jakarta XML bind 2.3.3 |
| AspectJ | 1.9.6 |
| HikariCP | 3.4.5 |
| Logback | 1.2.3 |
| SnakeYAML | 1.26 |

No Maven dependency convergence conflict was identified by the dependency tree command. Dependency counts and duplicates should be revalidated after every stage.

## C. Existing compilation and test status

### Environment

- Active Java: JDK 25.0.4.1 LTS.
- Maven wrapper runtime: Maven 3.8.1, also running on JDK 25.
- `JAVA_HOME`: `C:\Program Files\Java\jdk-25.0.4.1`.
- POM Java configuration: `<java.version>1.8</java.version>`.
- Git working tree: modified `pom.xml` and `src/test/java/com/backend/backend/ItemServiceTest.java`; untracked `.idea/`, `.github/`, `migration/`, plus a parent-level `../.idea/` entry.

### Validation results

| Check | Status | Details |
|---|---|---|
| Dependency tree | PASS | Resolved successfully; no Maven build failure. |
| Main source compile | PASS | `mvnw -q compile` completed successfully under JDK 25 with source/target 1.8. |
| Test compile | PASS | Test sources compiled as part of `mvnw test`. |
| Unit/context tests | FAIL | 1 test run: 1 error, 0 failures, 0 skipped. |
| Application startup test | FAIL | Spring context cannot initialize entity manager. |
| Database connectivity | FAIL | MySQL rejects `root` credentials in the configured environment. |
| Hibernate dialect | FAIL (downstream) | Hibernate reports that dialect resolution was unavailable because JDBC setup failed. |

The primary baseline test failure is `BackendApplicationTests.contextLoads`: `java.sql.SQLException: Access denied for user 'root'@'localhost'` followed by `HibernateException: Access to DialectResolutionInfo cannot be null`. This is a pre-existing environment/configuration failure and must not be assumed to be migration-induced.

The test suite contains database-dependent integration behavior; it is not isolated unit testing. Test classes extend `BackendApplicationTests`, loading a full Spring context. `ItemServiceTest` also performs database writes and `shouldSaveItem` creates an item, while several test methods are commented out.

## D. Java compatibility report

- Existing source/target: Java 8.
- Active runtime: Java 25, but this does not prove Java 8 application compatibility.
- Java 8 to 11: JAXB is an explicit concern. The project has `javax.xml.bind:jaxb-api`, but no application source usage was found. JDK 25 removed Java EE modules, and JAXB behavior must be resolved by dependency selection rather than by source assumptions.
- Java 9+ module risk: none obvious, but Maven 3.8.1 and plugin compatibility must be rechecked under JDK 11/17/21/25.
- Java internal APIs: no `sun.*`, `com.sun.*`, `Unsafe`, `setAccessible`, `SecurityManager`, `finalize` or reflection usage was found in source.
- Deprecated Java APIs: no deprecated JDK API usage was identified in source.
- The explicit JAXB dependency is the principal Java 8→11 compatibility dependency.
- Java 25-compatible JDK is already installed. JDK 8/11/17/21 are not currently evidenced and must be installed or verified before their respective stages.
- Maven compiler plugin is not explicitly configured; it is inherited from the Boot parent. At Spring 3/4 stages, compiler plugin/toolchain behavior must be revalidated.

## E. Spring Boot compatibility report

- Boot: 2.3.9.RELEASE, EOL-era framework stack.
- Spring Framework: 5.2.13.RELEASE.
- Spring Data: 2.3.7.RELEASE.
- Hibernate: 5.4.28.Final.
- Servlet: Java EE/Jakarta transition needed; current embedded Tomcat 9.0.43 uses the older servlet stack.
- Jackson: Jackson 2.11.4; Boot 4 migration requires Jackson 3/package review, while preserving serialized API contracts.
- Security: no Spring Security dependency or custom security configuration found; no security migration is needed unless the application omits required authentication by design.
- JPA: ten entities use `javax.persistence`; Boot 3 and 4 require migration to `jakarta.persistence` plus Hibernate 6/ORM 7-compatible behavior.
- Transaction: `javax.transaction.Transactional` must be replaced with `jakarta.transaction.Transactional` or preferably Spring's transaction annotation after verification.
- Native SQL: `OrderDao` contains native queries against `PlaceOrder`, `user`, `restaurant` and `item`; schema and dialect behavior require regression validation.
- DDL: `spring.jpa.hibernate.ddl-auto=update` is high-risk; migration should not alter schema behavior silently. A schema migration tool should be considered later, but only with approval.

## F. Risk assessment

| Risk | Severity | Rationale / mitigation |
|---|---|---|
| Existing database credentials and test environment | High | Tests cannot reach MySQL with configured credentials. Restore a controlled test database or dedicated test profile before migration validation. Never expose production credentials. |
| Jakarta persistence migration | Critical | All entity mappings and transaction imports change in Boot 3/4. Use focused package changes and compile/test. |
| Hibernate 5→6/7 behavior | Critical | Entity mappings, dialect, identifier generation and native SQL require database validation. |
| JDK 25 third-party compatibility | High | Current Boot 2.3/Hibernate/JUnit/ASM stack is not a valid target runtime assumption. Stage upgrades are mandatory. |
| Maven 3.8.1 | Medium | Wrapper predates modern JDK/toolchain behavior and should be reviewed/updated at an appropriate stage, not assumed compatible. |
| Jackson 2→3 | High | HTTP serialization/package and third-party compatibility must be reviewed; API output must be regression-tested. |
| Boot 4 starter modularization | High | Existing web and JPA starters require exact selected-release coordinate review. |
| Mixed JUnit 4/5 | Medium | JUnit 4 dependency and JUnit Vintage must be reconciled only after test ownership is known. |
| Database schema drift | High | `db.sql` and `ddl-auto=update` may not represent a controlled schema; Boot and Hibernate upgrades can expose differences. |
| Hard-coded database password | High | Credential is present in `application.properties`. Replace with environment/secret binding during migration planning, without changing behavior. |
| Native SQL portability | High | Native MySQL SQL and entity names may change behavior with Hibernate 6/7. |
| Existing uncommitted work | High | POM/test modifications must be preserved and migrated only after review. |

## G. Proposed file-by-file migration plan

No files are to be changed during baseline analysis. When approved, changes should be stage-isolated.

### POM and build

- `pom.xml`: staged parent and Java version updates, dependency cleanup and plugin/toolchain configuration.
- `bin/pom.xml`: determine whether it is legacy/generated or an intentional duplicate; do not change until ownership is confirmed.
- `.mvn/wrapper/maven-wrapper.properties`: update Maven wrapper only when required and tested.
- Add or update Maven Toolchains if JDK stages cannot be guaranteed by the active runtime.

### Java source migrations

- `src/main/java/com/backend/model/*.java`: migrate JPA imports to Jakarta at the Boot 3 stage; preserve table/entity names.
- `src/main/java/com/backend/dao/OrderDao.java`: migrate transaction import and validate native SQL transaction behavior.
- `src/main/java/com/backend/dao/*.java`: review Spring Data repository signatures and custom native queries.
- `src/main/java/com/backend/controller/*.java`: compile and test MVC mappings/JSON contracts; migrate framework APIs only if removed.
- `src/main/java/com/backend/service/*.java`: preserve business logic; add compatibility fixes only at compile/runtime boundaries.
- `src/main/java/com/backend/BackendApplication.java`: retain unless Boot 4 package or auto-configuration changes require it.

### Configuration

- `src/main/resources/application.properties`: externalize MySQL credentials and test environment settings; review renamed/removed properties; add explicit test profile/configuration.
- `src/main/resources/db.sql`: review and validate schema/data; do not execute destructive database commands.
- `bin/src/main/resources/application.properties`: determine whether empty legacy copy can remain or be removed.

### Tests

- `src/test/java/com/backend/backend/BackendApplicationTests.java`: remove JUnit 4 runner/Java 4 mix where it is no longer required, only after verifying test behavior.
- `src/test/java/com/backend/backend/ItemServiceTest.java`: preserve user modification; refactor database dependencies into an isolated test fixture rather than removing tests.
- `src/test/java/com/backend/backend/RestaurantControllerTest.java`: validate controller behavior and Spring context setup.
- Add dedicated API-contract, serialization and MySQL integration validation as separate migration-stage tests.

### Deployment and CI

- No Dockerfile, Kubernetes/Helm manifest or GitHub Actions workflow was found.
- No CI/CD JDK configuration exists in the inspected repository. Any deployment configuration outside this workspace must be supplied before later-stage validation.

## H. Dependencies requiring replacement or upgrade

The exact target coordinates must be selected from official release metadata and the chosen Boot BOM; no target versions are assumed here.

- Spring Boot parent and starters: upgrade through staged BOM versions.
- `spring-boot-starter-web`: Boot 4 likely requires selected modular starter review.
- `spring-boot-starter-data-jpa`: Boot 4 modular/BOM and Hibernate 7 review.
- `mysql:mysql-connector-java`: coordinate/artifact is legacy and must be checked against the selected Boot 4 release.
- `javax.xml.bind:jaxb-api`: replace/remove based on no source usage and selected Jakarta/JAXB requirements.
- JUnit 4 artifact: preserve only if JUnit 4 tests remain; the project currently contains Jupiter tests plus JUnit 4 assertions/imports.
- JUnit Vintage engine: review/reconcile with the selected Boot test BOM.
- Mockito 3.3.3: upgrade only through Boot-managed test dependency selection at later stages.
- Hibernate 5.4.28: replace by Boot-managed Hibernate 6/7 generations.
- Jackson 2.11.4: migrate/coordinate with Boot 4 Jackson 3, preserving JSON contracts.
- Tomcat 9.0.43: Boot 3/4 requires newer compatible embedded servlet runtime review.
- Maven 3.8.1 wrapper: verify/upgrade for JDK 25 and target plugin compatibility.
- Spring Boot devtools: verify compatibility and exclude from production packaging if applicable.

## I. Required JDK installations and build-tool configuration

- JDK 25: installed and currently used successfully for compile.
- JDK 8: required only for true baseline reproduction; not currently required as active JDK.
- JDK 11: required for stage 2.
- JDK 17: required for Java 17 and Boot 3.5 stages.
- JDK 21: required for stage 5.
- JDK 25: already installed and required for stages 6/7.
- Maven wrapper runtime: Maven 3.8.1. Confirm that each JDK stage uses the intended compiler and runtime JDK.
- Maven Toolchains should be added if the wrapper cannot guarantee compiler/runtime JDK selection.
- Docker/CI JDK versions must be inventoried outside this repository before deployment validation.

## J. Stage complexity and blockers

| Stage | Complexity | Major blockers / success prerequisites |
|---|---|---|
| Baseline | Medium | Database credentials/test database, JUnit mix, uncommitted POM/test changes. Baseline compile passes; tests fail. |
| Boot 2.3→2.7.18, Java 8 | Medium | Resolve 2.7.18, revalidate Maven plugin and test stack, preserve JUnit behavior, repair database test environment. |
| Java 8→11 | High | Verify JDK 11; identify JAXB/module/runtime issues; verify Byte Buddy/Mockito/ASM compatibility. |
| Java 11→17 | High | Verify JDK 17; update libraries, eliminate reflective/internal API problems, then run complete baseline suite. |
| Boot 2.7→3.5.x, Java 17 | Critical | Jakarta migration, Hibernate 5→6, Spring Data 3, Spring Security applicability, Tomcat 10/Servlet 5/6, configuration/property migration. |
| Java 17→21 | Medium/High | Verify JDK 21 runtime/build compatibility and re-run tests. |
| Java 21→25 | High | Verify Maven/compiler/plugin, ASM/Byte Buddy, Hibernate, tests and native image/reflection behavior if applicable. |
| Boot 3.5→4.x, Java 25 | Critical | Resolve exact stable Boot 4 release and BOM; Spring Framework 7; Jakarta EE 11/Servlet 6.1; Jackson 3; Hibernate 7; Security 7 (if applicable); starter modularization; embedded server; configuration removals; native SQL; API serialization. |

## Required approval before migration

The baseline report identifies no source/build mutation and no migration execution. The next action is to review this report and approve the first migration stage. Migration must begin only after explicit approval for a staged plan and branch strategy.
