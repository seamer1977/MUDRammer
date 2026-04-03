#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

PROJECT_FILE="src/Mudrammer.xcodeproj/project.pbxproj"
SOURCE_DIR="src/Mudrammer"

printf "\n== iOS modernization quick audit ==\n"

printf "\n[1/4] Deployment target values in project file:\n"
rg -n "IPHONEOS_DEPLOYMENT_TARGET = " "$PROJECT_FILE" || true

printf "\n[2/4] Xcode upgrade marker:\n"
rg -n "LastUpgradeCheck" "$PROJECT_FILE" || true

printf "\n[3/4] Deprecated UIKit/WebView API usage:\n"
rg -n "UIWebView|UIAlertView" "$SOURCE_DIR" -g '*.[mh]' || true

printf "\n[4/4] Explicit deprecated-API suppression hints:\n"
rg -n "deprecated-declarations" "$SOURCE_DIR" -g '*.[mh]' || true

printf "\nAudit complete.\n"
