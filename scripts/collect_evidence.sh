#!/usr/bin/env bash
# 제출용 히스토리와 팀원별 커밋 수를 docs/git-history.txt에 기록한다.
set -euo pipefail
cd "$(dirname "$0")/.."
git fetch --all --quiet || echo "원격 저장소에서 가져오지 못해 로컬 기록만 씁니다." >&2
{
    echo '$ git log --oneline --graph --all'
    git log --oneline --graph --all
    printf '\n$ git shortlog -sn --all --no-merges\n'
    git shortlog -sn --all --no-merges < /dev/null
} > docs/git-history.txt
echo "기록 완료: docs/git-history.txt"
