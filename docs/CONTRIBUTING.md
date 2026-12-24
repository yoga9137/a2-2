# Contributing Guide

> 초안이다. 팀 회의에서 고치고 확정한 뒤 이 줄을 지운다.

## 브랜치 전략: GitHub Flow

- `main`: 항상 깨지지 않는 상태. 직접 push하지 않고 PR로만 병합한다.
- `feature/*`: 작업 하나에 브랜치 하나. 병합하면 지운다.

우리 팀이 GitHub Flow를 선택한 이유 (3줄 이내, 팀이 직접 작성):

1.
2.
3.

## 브랜치 이름

`feature/<이름>-<주제>` 예: `feature/kim-math-utils`

## 커밋 메시지

`<타입>: <무엇을 바꿨는지>` 예: `feat: 두 날짜 사이의 일수를 세는 함수 추가`

| 타입 | 쓰는 때 |
| --- | --- |
| feat | 기능 추가 |
| fix | 오류 수정 |
| docs | 문서 |
| refactor | 동작은 그대로 두고 구조 개선 |
| test | 테스트 |
| chore | 설정, 정리 |

`update`, `fix`, `temp`, `wip`, `final`처럼 대상을 알 수 없는 메시지와 `bug fix`처럼 효과가 드러나지 않는 메시지는 쓰지 않는다.

## 작업 순서

1. Issue를 만들고 담당자를 정한다.
2. 최신 `main`에서 브랜치를 만든다: `git switch main && git pull && git switch -c feature/<이름>-<주제>`
3. 작업하고 push한 뒤 PR을 연다. 본문에 What, Why, How와 `Closes #번호`를 쓴다.
4. 1명 이상이 승인하고 대화가 모두 해결되면 작성자가 병합한다.

## 코드 리뷰

- "LGTM"만 남기지 않는다. PR마다 특정 줄이나 파일을 근거로 한 질문, 대안, 위험 지적을 1개 이상 쓴다.
- 작성자는 모든 코멘트에 답한다. 반영했으면 커밋을, 반영하지 않으면 이유를 적는다.
- 사람이 아니라 코드를 말한다. 예: "12번째 줄은 빈 목록이면 0으로 나누게 됩니다. 먼저 확인하면 어떨까요?"

## 충돌이 생기면

1. PR 작성자가 상대 작성자에게 알린다.
2. 작성자가 자기 브랜치에서 `git fetch origin && git merge origin/main`을 실행하고, 두 변경의 의도를 함께 확인해 고친다.
3. 실행해 확인한 뒤 커밋하고 push한다.
4. 상황과 결정 이유를 `docs/conflict-resolution.md`에 적는다.

공유 브랜치에는 `git push --force`와 rebase를 쓰지 않는다. 이미 push한 커밋을 취소할 때는 `git revert`를 쓴다.
