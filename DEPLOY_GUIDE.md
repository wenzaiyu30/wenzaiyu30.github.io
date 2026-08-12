# 🚀 部署指南 · GitHub Pages

本指南帮助你把网站免费部署到 GitHub Pages。

> ⏱ 预计耗时：首次操作约 15 分钟（主要是注册 GitHub）  
> 💰 费用：完全免费（.github.io 域名）

---

## 第 1 步：注册 GitHub 账号

1. 打开 [github.com](https://github.com) → 点击 **Sign up**
2. 填写用户名（建议用英文，如 `zhangsan-aero`）、邮箱、密码
3. 验证邮箱

> 📌 **用户名很重要** — 你的网站地址将是 `https://你的用户名.github.io/`

---

## 第 2 步：创建仓库

1. 登录后，点击右上角 `+` → **New repository**
2. 仓库名称**必须**填：`你的用户名.github.io`
   - 例：用户名是 `zhangsan-aero` → 仓库名是 `zhangsan-aero.github.io`
3. 选择 **Public**（公开）
4. **不要**勾选 "Add a README file"（我们要推送现有代码）
5. 点击 **Create repository**

---

## 第 3 步：修改配置

在推送前，需要把占位符改为你的实际信息：

### 3.1 修改 `hugo.toml`

```toml
# 第 1 行：改 baseURL
baseURL = "https://你的用户名.github.io/"
```

全文搜索 `YOUR_USERNAME`，全部替换为你的 GitHub 用户名。

### 3.2 修改 `deploy.ps1`（如果使用手动部署）

```powershell
# 第 25 行：改仓库地址
git push -f "https://github.com/你的用户名/你的用户名.github.io.git" ...
```

---

## 第 4 步：推送到 GitHub

在 PowerShell 中执行：

```powershell
cd site
git remote add origin https://github.com/你的用户名/你的用户名.github.io.git
git add -A
git commit -m "初始化个人网站"
git push -u origin main
```

> ⚠️ 推送时可能需要登录 GitHub。推荐使用 **GitHub CLI** 或 **Personal Access Token** 认证。

---

## 第 5 步：启用 GitHub Pages

1. 打开你的仓库页面 → **Settings** → **Pages**
2. **Source** 选择 **GitHub Actions**
3. 无需其他配置

---

## 第 6 步：等待自动部署

推送后，GitHub Actions 会自动构建部署：

1. 仓库页面 → **Actions** 标签
2. 看到 `Deploy Hugo site to Pages` 工作流在运行
3. 等待约 1–2 分钟，工作流变绿 ✅
4. 访问 `https://你的用户名.github.io/` 🎉

---

## 常见问题

| 问题 | 解决 |
|------|------|
| Actions 失败 | 点击失败的 job → 查看日志。常见原因：baseURL 未修改、submodule 未拉取 |
| 页面显示空白 | 检查 baseURL 是否以 `/` 结尾 |
| 主题样式丢失 | 确保 push 了 `.gitmodules` 和 `themes/PaperMod/` |
| 部署后内容是旧的 | 等 1–2 分钟缓存刷新，或按 Ctrl+F5 强制刷新 |
| 404 页面正常吗 | 正常！Hugo 自动生成 404.html |
| 想用自定义域名 | Settings → Pages → Custom domain 填入你的域名，并在 `hugo.toml` 中改 `baseURL` |

---

## 每次更新内容

发布新文章或修改内容后：

```powershell
cd site
git add -A
git commit -m "更新内容描述"
git push
```

GitHub Actions 会自动重新部署，**无需手动操作**。

---

## 备选：Vercel / Cloudflare Pages

如果 GitHub Pages 访问慢，也可用其他免费平台：

- **Vercel**：导入 GitHub 仓库 → 框架选 Hugo → 一键部署 → 获得 `xxx.vercel.app` 域名
- **Cloudflare Pages**：同上，获得 `xxx.pages.dev` 域名

这些平台在国内访问可能更快。
