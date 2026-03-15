---
name: git-github-init
description: '初始化本地 Git 仓库并发布到 GitHub。使用场景：新项目上传 GitHub、git init 初始化、gh repo create 创建远程仓库、首次推送代码、publish to GitHub、push to remote。'
argument-hint: '仓库名称（可选，默认使用当前目录名）'
---

# 初始化本地仓库并推送到 GitHub

## 适用场景

- 新项目需要上传到 GitHub
- 目录下还没有 `.git` 文件夹
- 需要同时完成本地初始化和远程仓库创建

## 前提条件

- 已安装 `git` 和 `gh`
- 已通过 `gh auth login` 完成 GitHub 认证（运行 `gh auth status` 验证）

## 流程

### 1. 初始化本地仓库

```bash
git init
git add .
git commit -m "初始提交"
```

### 2. 创建远程仓库并推送

**公开仓库：**
```bash
gh repo create <仓库名> --public --source=. --remote=origin --push
```

**私有仓库：**
```bash
gh repo create <仓库名> --private --source=. --remote=origin --push
```

> `--source=.` 指定当前目录，`--remote=origin` 自动添加远程地址，`--push` 自动推送。

### 3. 验证

```bash
git remote -v          # 确认 origin 已设置
git log --oneline      # 确认提交历史
```

## 常见问题

| 问题 | 原因 | 解决 |
|------|------|------|
| `gh: command not found` | gh CLI 未安装 | `brew install gh` |
| `Repository already exists` | 同名仓库已存在 | 换名称或直接 `git remote add origin <url>` |
| `Authentication failed` | Token 失效 | `gh auth login` 重新认证 |
| `fatal: not a git repository` | 未 init | 先执行 `git init` |
