
#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"

echo "========== PROJECT DISCOVERY =========="

if [[ -f "$ROOT/pom.xml" ]]; then
    echo "Build tool: Maven"

    if [[ -f "$ROOT/mvnw" ]]; then
        echo "Maven wrapper: Available"
    fi

    grep -nE 'java.version|maven.compiler.(source|target|release)' \
        "$ROOT/pom.xml" || true

    grep -nE 'spring-boot-starter-parent|spring-boot-dependencies' \
        "$ROOT/pom.xml" || true

elif [[ -f "$ROOT/build.gradle" || -f "$ROOT/build.gradle.kts" ]]; then
    echo "Build tool: Gradle"

    if [[ -f "$ROOT/gradlew" ]]; then
        echo "Gradle wrapper: Available"
    fi

    grep -nE 'sourceCompatibility|JavaLanguageVersion|org.springframework.boot' \
        "$ROOT"/build.gradle* || true

else
    echo "No Maven or Gradle root build file found."
    exit 1
fi

echo "Java runtime:"
java -version 2>&1 || true

echo "Java home:"
echo "${JAVA_HOME:-NOT_SET}"

echo "======================================="
