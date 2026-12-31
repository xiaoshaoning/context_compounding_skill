---
name: context-compounding
description: 把非显然的技术决策与踩坑经验结构化存进个人库，供下一次决策检索。在做出非显然技术决策时，或踩坑并找到根因后使用。纯查询、小改动、rg 能找到的事实不触发。
---

# Context Compounding

个人库: `~/.agent-context/`（单层目录，每条一个文件，所有 agent 共用一份）。仓库只放指针 `docs/CONTEXT.md`。

## 触发

- 做出非显然的技术决策
- 踩坑并找到根因
- **不触发**：纯查询 / 小改 / `rg` 能找到的事实

## 检索

```bash
rg -n '^# ' ~/.agent-context/              # 列出所有条目（标题即一句摘要）
rg -n -i <关键词> ~/.agent-context/         # 按关键词找
```

## 写入

文件名 `YYYY-MM-DD-slug.md`，正文固定四段：

```markdown
# <一句摘要>

Repo: <仓库名>   # 跨仓库通用写 all

- 决策/教训: <一句>
- 为什么: <一句>
- 何时作废: <一句，条件出现就删本条>
- 出处: <文件/命令/链接>
```

同时在当前仓库 `docs/CONTEXT.md` 追加一行：

```
<一句结论> — ~/.agent-context/<file>.md
```

## 自检

写完跑一次，失败就修格式，别留着：

```bash
bash check.sh
```

`SKIP` 表示库里还没有条目或列一指针文件不存在（正常）；`FAIL` 才是问题。
