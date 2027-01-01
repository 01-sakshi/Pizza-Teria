
#!/usr/bin/env bash

set -uo pipefail

mkdir -p migration/reports

REPORT="migration/reports/validation-report.md"

echo "# Migration Validation Report" > "$REPORT"
echo "" >> "$REPORT"
echo "Generated: $(date -Iseconds)" >> "$REPORT"

run_check() {
    local name="$1"
    shift

    echo ""
    echo "Executing: $name"

    if "$@" >> "$REPORT" 2>&1; then
        echo "PASS: $name"
        echo "- PASS: $name" >> "$REPORT"
    else
        echo "FAIL: $name"
        echo "- FAIL: $name" >> "$REPORT"
    fi
}

if [[ -f mvnw ]]; then
    run_check "Maven compilation" ./mvnw -B -DskipTests compile
    run_check "Maven unit tests" ./mvnw -B test

elif [[ -f gradlew ]]; then
    run_check "Gradle compilation" ./gradlew compileJava
    run_check "Gradle unit tests" ./gradlew test

else
    echo "No supported build tool found."
    exit 1
fi

echo ""
echo "Validation report: $REPORT"
