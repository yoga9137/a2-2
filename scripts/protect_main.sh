#!/usr/bin/env bash
# main 브랜치 보호 규칙을 켠다. 저장소 관리자가 gh에 로그인한 상태에서 실행한다.
# 무료 계정에서는 공개 저장소에만 적용할 수 있다.
# 사용법: bash scripts/protect_main.sh <소유자>/<저장소>
set -euo pipefail
[ $# -eq 1 ] || { echo "사용법: bash $0 <소유자>/<저장소>" >&2; exit 1; }
gh api --method PUT "repos/$1/branches/main/protection" --input - <<'JSON'
{
  "required_status_checks": null,
  "enforce_admins": true,
  "required_pull_request_reviews": { "required_approving_review_count": 1, "dismiss_stale_reviews": true },
  "restrictions": null,
  "required_conversation_resolution": true,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON
echo
echo "적용했다. Settings → Branches 화면을 캡처해 SUBMISSION.md에 연결한다."
