#!/usr/bin/env bash
# 임시 폴더에서 충돌 2종과 되돌리기 4종을 재현해 보여 준다. 이 저장소는 건드리지 않는다.
# 혼자 연습하는 용도다. 제출 기록은 팀 저장소에서 실제로 겪은 일로 작성한다.
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_PAGER=cat LC_ALL=C.UTF-8
export GIT_AUTHOR_NAME=practice GIT_AUTHOR_EMAIL=practice@example.com GIT_COMMITTER_NAME=practice GIT_COMMITTER_EMAIL=practice@example.com
title() { printf '\n\n===== %s =====\n' "$*"; }
run() { printf '\n$ %s\n' "$*"; "$@" || echo "(종료 코드 $?)"; }

git init -q --bare "$work/remote.git"
git init -q -b main "$work/repo"; cd "$work/repo"
git remote add origin "$work/remote.git"
printf '인사말\n안녕하세요\n끝\n' > greeting.txt
git add . && git commit -qm "docs: 인사말 추가" && git push -q origin main

title "충돌 1: 같은 줄을 다르게 수정"
git switch -qc feature/a; sed -i.bak 's/안녕하세요/반갑습니다/' greeting.txt; rm greeting.txt.bak; git commit -qam "docs: 인사말을 반갑습니다로 변경"
git switch -q main; git switch -qc feature/b; sed -i.bak 's/안녕하세요/어서 오세요/' greeting.txt; rm greeting.txt.bak; git commit -qam "docs: 인사말을 어서 오세요로 변경"
git switch -q main; run git merge --no-edit feature/a
run git merge --no-edit feature/b
echo "HEAD 쪽은 지금 브랜치(main), 아래쪽은 합치려는 브랜치의 내용이다."
run cat greeting.txt
printf '인사말\n반갑습니다. 어서 오세요\n끝\n' > greeting.txt
run git add greeting.txt
run git commit -m "merge: feature/b 병합, 두 인사말을 모두 유지"

title "충돌 2: 한쪽은 삭제, 한쪽은 수정"
git switch -qc feature/delete; git rm -q greeting.txt; git commit -qm "chore: 인사말 파일 제거"
git switch -q main; echo "추가 문장" >> greeting.txt; git commit -qam "docs: 인사말에 문장 추가"
run git merge --no-edit feature/delete
run git status --short
echo "두 사람의 의도를 확인한 뒤 남길지(git add) 지울지(git rm) 정한다. 여기서는 남긴다."
run git add greeting.txt
run git commit -m "merge: feature/delete 병합, 수정된 인사말 파일은 유지"
git push -q origin main

title "되돌리기 1: commit --amend (push 전 메시지 수정)"
echo memo > memo.txt; git add .; git commit -qm "docs: 메모 추기"
run git log --oneline -1
run git commit --amend -m "docs: 메모 추가"
run git log --oneline -1
echo "해시가 바뀌었다. 고친 것이 아니라 새 커밋으로 바꾼 것이라 push한 커밋에는 쓰지 않는다."

title "되돌리기 2: reset --soft (로컬 커밋 취소, 변경 유지)"
run git reset --soft HEAD~1
run git status --short

title "되돌리기 3: revert (push한 커밋 취소)"
git commit -qm "docs: 메모 추가"; git push -q origin main
run git revert --no-edit HEAD
run git log --oneline -2
run git push origin main
echo "취소도 커밋으로 남으므로 강제 push가 필요 없다."

title "되돌리기 4: stash (작업을 치워 두고 브랜치 이동)"
echo "작업 중" >> greeting.txt
run git stash push -m "인사말 작업 중"
run git switch feature/a
run git switch main
run git stash pop

title "전체 히스토리"
run git log --oneline --graph --all
