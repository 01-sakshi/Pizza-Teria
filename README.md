# Pizza-Teria

Pizza-Teria is a restaurant and food-ordering application with an Angular frontend and a Spring Boot REST backend. The backend manages menu items, categories, restaurants, locations, carts, orders, users, pizza sizes, and toppings.

## Repository Layout

- `frontend/` - Angular 8 single-page application.
- `backend/` - Java 25, Spring Boot 4.2.1 Maven application.
- `backend/src/main/resources/db.sql` - MySQL schema and sample-data script. Review it before running against any database.
- `backend/migration/` - staged Java/Spring migration configuration, scripts, and reports.
- `backend/.github/` - repository-specific Copilot migration agent and skills.

The active Maven build is `backend/pom.xml`. `backend/bin/` contains a separate legacy application copy with its own old POM; it is not part of the active Maven reactor or the migration described here.

## Technology

### Frontend

- Angular 8 and Angular CLI 8
- TypeScript 3.4
- Angular Material, Bootstrap, and RxJS

### Backend

- Java 25
- Spring Boot 4.2.1
- Spring Framework 7.1.1 and Spring Data JPA 4.2.1
- Hibernate ORM 7.4.18.Final
- Embedded Tomcat 11.0.30
- Jackson 3.1.9
- MySQL Connector/J 26.10.0, managed by the Spring Boot BOM
- JUnit Jupiter 6.1.3, with JUnit 4 retained for existing tests

## Prerequisites

- Java 25 JDK
- MySQL 8.x
- Node.js and npm versions compatible with Angular CLI 8 (this frontend uses older Angular tooling; the newest Node release may not be compatible)

The frontend currently calls the backend at `http://localhost:8080`. Run the backend on that port for local development. Several controllers permit the Angular dev server origin `http://localhost:4200`.

## Local Setup

1. Create a local MySQL database named `pizzateria` and configure datasource URL, username, and password in `backend/src/main/resources/application.properties` for your local environment.
2. The backend has `spring.jpa.hibernate.ddl-auto=update`. Review the schema and sample data in `backend/src/main/resources/db.sql` before applying it; use a disposable local database, never production.
3. Start the backend:

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

4. In another terminal, install frontend dependencies and start Angular:

```powershell
cd frontend
npm ci
npm start
```

The Angular application is served at `http://localhost:4200`.

## Build and Tests

Backend clean compile and test suite:

```powershell
cd backend
$env:JAVA_HOME = "C:\Path\To\JDK-25"
.\mvnw.cmd clean test
```

The most recent Stage 7 validation used JDK 25.0.4.1 and Spring Boot 4.2.1. It compiled 43 application sources and passed all 12 tests. The tests and application startup use a configured local MySQL database.

Frontend build and tests:

```powershell
cd frontend
npm run build
npm test -- --watch=false
```

Frontend build/test results have not been recorded as part of the Java/Spring migration stages.

## API Areas

The backend exposes REST endpoints for:

- Items and categories: `/items`
- Restaurants: `/restaurant`
- Locations: `/location`
- Cart: `/cart`
- Orders: `/order`
- Login and registration: `/login`, `/register`, `/checkUserName`, `/api/register`
- Pizza sizes and toppings: `/sizes`, `/toppings`
- Administrative item, location, and restaurant operations: `/api`

The complete route and request/response behavior is defined in `backend/src/main/java/com/backend/controller/`.

## Java and Spring Migration

The active backend was migrated incrementally and validated at each stage:

| Stage | Java | Spring Boot | Result |
|---|---:|---:|---|
| Baseline | 8 | 2.3.9.RELEASE | Analysis recorded |
| 1 | 8 | 2.7.18 | Passed |
| 2 | 11 | 2.7.18 | Passed |
| 3 | 17 | 2.7.18 | Passed |
| 4 | 17 | 3.5.16 | Passed; Jakarta/Hibernate 6 migration |
| 5 | 21 | 3.5.16 | Passed |
| 6 | 25 | 3.5.16 | Passed |
| 7 | 25 | 4.2.1 | Passed for active root Maven application |

Stage reports are in [`backend/migration/reports/`](backend/migration/reports/). Stage 7 specifically records the Boot 4 modular starter and Jackson 3 migration, database and REST checks, and remaining caveats.

## Migration Agent

The Java migration agent and its repository instructions/skills are in `backend/.github/`. Migration settings and read-only validation scripts are in `backend/migration/config/` and `backend/migration/scripts/`.

## Security and Publishing Notes

- Review `backend/src/main/resources/application.properties` before publishing. The tracked configuration currently contains database credential/key material. Do not publish live secrets; rotate any real credentials and move configuration to environment variables or a secret manager. Because the file appears in Git history, changing only the current file does not erase historical values.
- The backend has an application-level login flow but no Spring Security configuration or password hashing was found. Do not treat it as production-ready authentication without a separate security review.
- Do not commit `.idea/` or session-only `backend/prompts.md` files. Commit the migration reports and agent files only if you want that project documentation and workflow shared with collaborators.
