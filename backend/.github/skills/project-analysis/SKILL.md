
---
name: project-analysis
description: Analyse Java Spring Boot repositories, identify current versions, modules, dependencies, architecture, compatibility risks and migration prerequisites. Use before any migration.
---

# Project Analysis Skill

Analyse the entire repository before making changes.

## Step 1: Detect build system

Look for:
- pom.xml
- settings.gradle
- build.gradle
- build.gradle.kts
- Maven wrapper
- Gradle wrapper

Support multi-module projects.

## Step 2: Detect Java version

Inspect:
- java.version
- maven.compiler.source
- maven.compiler.target
- maven.compiler.release
- Gradle toolchains
- Java CI configuration
- Dockerfiles

Distinguish the configured compilation version from the actual runtime JDK.

## Step 3: Detect Spring Boot version

Inspect:
- Spring Boot parent
- Spring Boot BOM
- Spring Boot Gradle plugin
- Dependency management
- Explicit Spring Framework dependencies

## Step 4: Analyse dependencies

Identify:
- Spring Framework
- Spring Security
- Spring Data
- Hibernate
- Jackson
- Lombok
- MapStruct
- Spring Cloud
- Kafka
- Redis
- Database drivers
- Logging frameworks
- Internal company libraries

## Step 5: Scan source code

Identify:
- javax imports
- JDK internal API usage
- Deprecated Java APIs
- Removed Java APIs
- Deprecated Spring APIs
- Deprecated Hibernate APIs
- Reflection usage
- Serialization dependencies
- Custom security configurations

## Step 6: Analyse testing

Identify:
- JUnit version
- Mockito version
- Integration tests
- Testcontainers
- JaCoCo
- Existing test coverage

## Output

Create migration/reports/project-analysis.md.

Include a compatibility matrix, dependency inventory, migration risks and recommended upgrade stages.

Do not modify application files during analysis.
