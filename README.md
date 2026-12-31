# context-compounding

A portable agent skill. Any LLM agent can read `SKILL.md` and use it. The skill does not depend on a specific agent.

The personal store is `~/.agent-context/`. All agents and all repositories share the same store.

Install the skill in the skills directory of your agent. Replace the example path with the path of your agent.

```bash
# Unix-like
ln -s "$PWD" ~/.claude/skills/context-compounding
# Windows
mklink /J "%USERPROFILE%\.claude\skills\context-compounding" "D:\Projects\github\xiaoshaoning\context_skill"
```

Check the store: `bash check.sh`
