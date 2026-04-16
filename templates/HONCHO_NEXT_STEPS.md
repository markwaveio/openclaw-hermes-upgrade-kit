# Honcho Next Steps

## 1. Prepare config

```bash
cd ~/.openclaw/integrations/honcho
cp .env.example .env
```

Then fill in your real provider keys in `.env`.

## 2. Start Honcho

```bash
docker compose up -d --build
docker compose ps
curl http://127.0.0.1:8787/health
```

## 3. Connect agents

Use one shared workspace and stable peer IDs.

Suggested neutral layout:

- workspace: `team-memory`
- user peer: `user`
- agent peers:
  - `planner-agent`
  - `executor-agent`
  - `gateway-agent`

## 4. Verify behavior

After writing some sessions/messages into Honcho, verify:

- user summary can be retrieved
- one agent summary can be retrieved
- session context can be retrieved

## 5. Important boundary

Honcho is a memory and modeling layer.
It is not your orchestrator, scheduler, or transport layer.
