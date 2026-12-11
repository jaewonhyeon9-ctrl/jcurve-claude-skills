# 자동화에서 `claude -p` 부를 때 토큰이 새는 곳

예약 작업(cron·launchd)에서 `claude -p` 를 부르면, 평소 대화창에 붙여 둔 **연결 도구(MCP)·스킬 목록·개인 설정이 매번 통째로 실립니다.** 도구를 많이 깔아 둔 환경에서는 "숫자 1만 답해" 한 번에 입력이 약 90만 토큰까지 커졌습니다.

## 실측 (같은 질문, 같은 모델)

| 설정 | 입력 토큰 | 비용 |
|---|---|---|
| 기본 `claude -p` | 약 900,000 | 약 3.6달러 |
| `--strict-mcp-config --mcp-config '{"mcpServers":{}}'` | 약 25,000 | 약 0.1달러(첫 회) |
| 위 + `--disable-slash-commands --setting-sources project` | 약 3,000 | 약 0.002달러 |

## 이렇게 부르세요

```bash
claude -p "할 일" --model sonnet \
  --strict-mcp-config --mcp-config '{"mcpServers":{}}' \
  --disable-slash-commands --setting-sources project \
  --max-budget-usd 1
```

- 연결 도구가 꼭 필요하면 `--mcp-config` 에 **그 서버 하나만** 넣습니다.
- `--max-budget-usd` 로 한 번에 쓸 수 있는 상한을 걸어 둡니다.
- 10분마다 도는 작업이면, 실패한 대상에 같은 호출을 되풀이하지 않게 막습니다.

점검은 [`agents/automation-cost-auditor.md`](../agents/automation-cost-auditor.md) 에이전트에게 맡기면 표로 정리해 줍니다.
