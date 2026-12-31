# context-compounding

通用 agent skill：任何 LLM agent 读 `SKILL.md` 即可使用，不依赖特定 agent（pi / Claude Code / 其他支持 `SKILL.md` 的工具）。个人库固定为 `~/.agent-context/`，跨 agent、跨仓库共用一份。

装进你的 agent 的 skills 目录（示例路径按你的 agent 替换）：

```bash
# 类 Unix
ln -s "$PWD" ~/.claude/skills/context-compounding
# Windows
mklink /J "%USERPROFILE%\.claude\skills\context-compounding" "D:\Projects\github\xiaoshaoning\context_skill"
```

自检：`bash check.sh`
