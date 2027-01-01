
---
name: java-upgrade
description: Migrate Java applications between Java 8, 11, 17, 21 and 25. Identify JDK incompatibilities and update build and runtime configurations.
---

# Java Upgrade Skill

## Objective

Upgrade the application to the requested Java target version.

## Mandatory checks

Inspect:

1. Java source compatibility.
2. Java target compatibility.
3. Maven compiler plugin.
4. Gradle Java toolchain.
5. Maven and Gradle wrapper.
6. Annotation processors.
7. Compiler plugins.
8. Docker base images.
9. CI/CD JDK configuration.
10. Application server compatibility.

## Java 8 to 11

Check:
- Removed Java EE modules.
- JAXB.
- JAX-WS.
- JAF.
- Nashorn usage.
- Illegal reflective access.
- Internal JDK APIs.
- TLS and security changes.

## Java 11 to 17

Check:
- Strong encapsulation.
- Deprecated and removed APIs.
- Reflection.
- Annotation processors.
- Lombok compatibility.
- JVM arguments.
- Serialization compatibility.

## Java 17 to 21

Check:
- Library compatibility.
- Framework compatibility.
- JVM arguments.
- Compiler plugins.
- Runtime behavior.

## Java 21 to 25

Check:
- Compiler and build plugin compatibility.
- Annotation processors.
- Third-party dependencies.
- Runtime behavior.
- Deprecated APIs.
- Docker images.
- CI/CD configuration.

Use OpenRewrite recipes when available.

Never introduce new Java language features solely because they are available.

Preserve the existing coding style unless explicitly requested.

## Validation

Run the project's build and test commands.

Report all unresolved issues.
