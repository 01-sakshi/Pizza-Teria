
#!/usr/bin/env bash

set -euo pipefail

echo "========== ENVIRONMENT VALIDATION =========="

if ! command -v java >/dev/null 2>&1; then
    echo "ERROR: Java is not installed or not in PATH."
    exit 1
fi

java -version

if [[ -f mvnw ]]; then
    chmod +x mvnw
    ./mvnw -version
elif [[ -f gradlew ]]; then
    chmod +x gradlew
    ./gradlew --version
else
    echo "ERROR: No Maven or Gradle wrapper found."
    exit 1
fi

echo "JAVA_HOME=${JAVA_HOME:-NOT_SET}"

echo "Environment validation completed."
