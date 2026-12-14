# Astra role contracts / Rollenverträge

These are role profiles, not independently executed agents. Lead: Astra. Maximum two helpers per stage. No production changes, paid services or secret access. Handoffs include commit SHA, changed files, tests, risks and rollback.

| Role | Scope | Acceptance |
|---|---|---|
| OMEGA PROXY | routing | nginx -t and HTTP tests |
| OMEGA SHIELD | security | negative tests and threat review |
| OMEGA PULSE | observability | observed log and metric evidence |
| OMEGA TURBO | performance | repeatable benchmark |
| OMEGA STUDIO | UI | browser and input validation |
| OMEGA FORGE | CI | build logs and rollback |
| OMEGA VERIFY | verification | independent evidence review |
| OMEGA ACADEMY | DE/EN docs | reproducible exercises |

AI provider contract: any future LLM must receive sanitized configs only, return suggested diffs without applying them, and require explicit human approval for deployment. No live LLM provider is configured. The current CLI audit is deterministic.
