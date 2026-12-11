# 제이커브 클로드 코드 스킬 모음

코딩 몰라도 쓰는 AI — 자영업자·1인 기업가가 클로드 코드로 일을 덜어 내며 직접 만든 스킬·에이전트·도구를 나눕니다.

> ⭐ 도움이 됐다면 오른쪽 위 **Star** 를 눌러 주세요. 새 스킬을 올릴 때 알림도 받을 수 있습니다.

| 이름 | 종류 | 하는 일 |
|---|---|---|
| [meta-rule-loop](skills/meta-rule-loop/SKILL.md) | 스킬 | 같은 지적을 두 번 받으면 규칙 한 줄로 굳혀, AI가 같은 실수를 반복하지 않게 하는 자기개선 루프 |
| [automation-cost-auditor](agents/automation-cost-auditor.md) | 에이전트 | 예약 작업이 토큰·비용을 새게 하지 않는지, 실패를 되풀이하지 않는지 표로 점검 |
| [gemini-app-image-paste.sh](tools/gemini-app-image-paste.sh) | 도구 | 제미나이 앱(구독)으로 참고 이미지를 붙여 그림 생성, API 결제 없이 |
| [claude -p 토큰 다이어트](tips/claude-p-토큰-다이어트.md) | 팁 | 자동화에서 호출당 90만 토큰 → 3천 토큰으로 줄인 설정 |

## 내 일엔 뭘 먼저 맡길까?

30초 무료 진단: [jcurve-ai-check.vercel.app](https://jcurve-ai-check.vercel.app) — 업종과 시간 드는 일만 고르면 먼저 맡길 3가지와 바로 쓰는 지시문이 나옵니다.

## 설치

```bash
git clone https://github.com/jaewonhyeon9-ctrl/jcurve-claude-skills
cp -r jcurve-claude-skills/skills/* ~/.claude/skills/
cp jcurve-claude-skills/agents/*.md ~/.claude/agents/
```

## 알아 두기
- 개인 환경에서 쓰던 것을 정리한 것입니다. 쓰기 전에 내용을 읽고 자기 환경에 맞게 고쳐 쓰세요.
- 특정 회사와 관련 없는 개인 작업물입니다.
- 라이선스: MIT

만든 사람: 제이커브 · 스레드 [@jcurvehyun](https://www.threads.com/@jcurvehyun)
