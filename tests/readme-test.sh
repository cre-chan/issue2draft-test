#!/usr/bin/env bash
set -euo pipefail

repository_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
readme=$repository_root/README.md

grep -Fq 'ワークフローのデモ用リポジトリ' "$readme"
grep -Fq 'bash tests/readme-test.sh' "$readme"
grep -Fq 'bash tests/validate-patch-test.sh' "$readme"

echo "README tests passed"
