# Stage 4 Migration Report: Spring Boot 3.5.16

**Date:** 2026-12-28

**Source:** Java 17 / Spring Boot 2.7.18

**Target:** Java 17 / Spring Boot 3.5.16

**Status:** PASS

## Summary

Stage 4 upgraded Spring Boot from 2.7.18 to 3.5.16, the latest stable 3.5.x release resolved from Maven Central metadata. Java remains at 17. Jakarta Persistence and Jakarta Transaction imports were migrated, no business logic was changed, and JUnit coverage was preserved.

## Resolved target

- Spring Boot: 3.5.16
- Java: 17
- Spring Framework: 6.2.19
- Spring Data JPA: 3.5.13
- Hibernate ORM: 6.6.53.Final
- Jakarta Persistence: 3.1.0
- Jakarta Transaction: 2.0.1
- Embedded Tomcat: 10.1.55
- Jackson 2: 2.21.4
- MySQL Connector/J: 9.7.0
- JUnit Jupiter: 5.12.2
- JUnit 4: 4.13.2

## POM changes

- Changed Spring Boot parent from `2.7.18` to `3.5.16`.
- Retained Java 17 compiler configuration.
- Retained `spring-boot-starter-data-jpa`.
- Retained `spring-boot-starter-web`.
- Retained `com.mysql:mysql-connector-j`; its Boot-managed version changed to 9.7.0.
- Retained JUnit 4 to preserve existing test behavior.
- Retained `spring-boot-starter-test` for JUnit Jupiter and test support.
- Removed the obsolete explicit `javax.xml.bind:jaxb-api:2.3.0` dependency because no application JAXB source usage was found and Hibernate supplies Jakarta-compatible JAXB runtime support.

No Spring Security, Spring Cloud, Kafka, Redis or messaging dependency was added because none existed in the baseline.

## Jakarta migration

The following application imports were migrated:

- `javax.persistence.Entity` → `jakarta.persistence.Entity`
- `javax.persistence.Id` → `jakarta.persistence.Id`
- `javax.transaction.Transactional` → `jakarta.transaction.Transactional`

Migrated files:

- `Admin.java`
- `Cart.java`
- `Category.java`
- `Item.java`
- `Location.java`
- `Order.java`
- `PizzaSize.java`
- `PizzaToppings.java`
- `Restaurant.java`
- `User.java`
- `OrderDao.java`

No Java SE `javax` package was migrated. No global package replacement was performed.

## Hibernate and JPA compatibility

- Hibernate upgraded from 5.6.15.Final to 6.6.53.Final.
- JPA upgraded to Jakarta Persistence 3.1.0.
- Entity names and mapped fields were preserved.
- Spring Data JPA upgraded to 3.5.13.
- Native queries in the DAO interfaces were retained for behavior comparison.
- `ddl-auto=update` remained unchanged; schema behavior requires continued database validation.
- Startup confirmed MySQL 8.0.36 and HikariCP connectivity.

## Framework and web compatibility

- Spring Framework 6.2.19 resolved successfully.
- Apache Tomcat 10.1.55 / Servlet 6 compatibility resolved successfully.
- Spring MVC context initialized successfully.
- REST endpoint `/items` returned successfully and serialized application JSON through Jackson 2.
- No Spring Security dependency or security configuration exists; no authentication or authorization changes were made.

## Configuration review

Existing application properties remain:

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`
- `spring.jpa.show-sql`
- `spring.jpa.hibernate.ddl-auto`
- `fileStorage=/assets`

No renamed Boot 3 property used by the application was found. No properties migrator dependency was required or retained.

## Dependency validation

`mvnw dependency:tree -Dscope=test` completed successfully. No dependency convergence conflict was identified.

## Compilation

`mvnw clean compile` completed successfully under JDK 17.

- Application source files compiled: 43
- Maven Compiler Plugin: 3.14.1
- Java release: 17
- Result: BUILD SUCCESS

A clean test run was also used after removal of the obsolete JAXB API dependency.

## Tests

`mvnw clean test` completed successfully.

| Test class | Tests | Failures | Errors | Skipped |
|---|---:|---:|---:|---:|
| `BackendApplicationTests` | 1 | 0 | 0 | 0 |
| `ItemServiceTest` | 7 | 0 | 0 | 0 |
| `RestaurantControllerTest` | 2 | 0 | 0 | 0 |
| **Total** | **10** | **0** | **0** | **0** |

JUnit 4 and JUnit Jupiter coverage were preserved.

## Database validation

Startup and tests validated:

- MySQL JDBC connection through HikariCP.
- MySQL database version 8.0.36.
- Hibernate 6.6.53 entity initialization.
- JPA EntityManagerFactory initialization.
- Spring Data JPA repository scanning: 11 repository interfaces.
- Native and derived database queries used by the test suite.

## REST validation

A live GET request was made to `/items`.

- Status: successful
- Server: embedded Tomcat 10.1.55
- JSON response: successfully returned
- Existing item fields and values were preserved.

## Application startup

Startup was validated on an ephemeral port.

- Spring Boot: 3.5.16
- Java runtime: 17.0.9
- Embedded server: Tomcat 10.1.55
- Tomcat started on port 60276
- Hibernate 6.6.53 initialized
- HikariCP connected successfully
- JPA EntityManagerFactory initialized
- `Started BackendApplication` logged successfully
- Startup time: 17.005 seconds

## Security validation

No Spring Security dependency or security configuration is present. No security behavior was added or weakened. This result does not add authentication or authorization to an application that previously had none.

## Risks retained for later stages

- Java 21 migration is not started.
- Java 25 migration is not started.
- Spring Boot 4 migration is not started.
- Jackson remains Jackson 2 because this is still Spring Boot 3.5.
- `spring.jpa.open-in-view=true` remains enabled by default and is not changed in this stage.
- Database schema management remains `ddl-auto=update`.
- REST and database behavior should receive broader API-contract testing before the next major upgrade.

## Stage status

- Spring Boot target 3.5.16 resolved: PASS
- Java 17 retained: PASS
- Jakarta Persistence migration: PASS
- Jakarta Transaction migration: PASS
- Hibernate 6 startup: PASS
- Dependency resolution: PASS
- Clean compilation: PASS
- Unit tests: PASS
- Integration/context tests: PASS
- MySQL interaction: PASS
- REST API validation: PASS
- Application startup: PASS
- Business logic changed: NO
- Java 21 migration: NOT STARTED

Stage 4 is complete.
