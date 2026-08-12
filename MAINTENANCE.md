# 📋 维护指南

本指南简洁到能记住。高三学业忙？**发新文章只需 3 步**。

---

## 🖊 发新博客文章（3 步）

```
第 1 步: 复制模板
第 2 步: 写文章
第 3 步: 推送
```

### 详细操作

**第 1 步：复制一篇示例文章作为模板**

```powershell
# 在 PowerShell 中
cd site
copy content\posts\aerospace\bernoulli-lift-principle.md content\posts\你的分类\新文章.md
```

分类目录说明：

| 目录 | 用途 |
|------|------|
| `content/posts/aerospace/` | 航空航天 |
| `content/posts/physics-mechanics/` | 物理与力学 |
| `content/posts/math/` | 数学 |
| `content/posts/programming/` | 编程 |

**第 2 步：用 VS Code 编辑新文件**

修改 `---...---` 之间的 frontmatter（标题、日期、描述、tags、categories），然后写正文。

**第 3 步：推送**

```powershell
cd site
git add -A
git commit -m "新文章: 文章标题"
git push
```

> 推送后 GitHub Actions 自动部署，1–2 分钟后网站上就能看到。

---

## ✏️ 更新个人信息

| 要改什么 | 改哪个文件 |
|----------|-----------|
| 昵称/署名 | `hugo.toml`（搜索 `YourName` 全部替换） |
| 教育背景 | `content/about/index.md` |
| 技能/规划 | `content/about/index.md` |
| 邮箱 | `hugo.toml` + `content/contact/index.md` |
| GitHub 用户名 | `hugo.toml` + `content/contact/index.md` |
| 首页头像 | 放图片到 `static/images/avatar.webp`，取消 `hugo.toml` 中 `imageUrl` 的注释 |

> 📌 不确定具体的？打开 `content-plan.md` 查看完整清单。

---

## 🆕 添加新项目

1. 复制 `content/projects/lumen-running-club.md` 作为模板
2. 修改 frontmatter 和内容
3. 推送

新项目会自动出现在 `/projects/` 页面。

---

## 🔄 更新 PaperMod 主题

```powershell
cd site
git submodule update --remote --merge
git add themes/PaperMod
git commit -m "更新 PaperMod 主题"
git push
```

> ⚠️ 更新后先本地 `hugo server` 预览，确认没破坏再推送。

---

## 🎨 修改配色/样式

编辑 `assets/css/extended/custom.css`。不会 CSS？只改这两个值就能换主色调：

```css
:root[data-theme="dark"] {
  --theme: #0B0F19;    /* 背景色 */
  --entry: #101A2E;    /* 卡片色 */
}
```

---

## 🏠 本地预览

```powershell
cd site
hugo server -D
# 浏览器打开 http://localhost:1313
# 修改文件后自动刷新
```

---

## ⚠️ 合规红线（每次发布前自查）

| # | 规则 |
|---|------|
| 1 | **不发布涉密或敏感内容** — 军工相关只写公开基础科学（教材/维基百科已有内容） |
| 2 | **不公开个人隐私** — 手机号、身份证号、家庭住址绝不出现在网站上 |
| 3 | **不采用付费服务** — GitHub Pages 免费，不要引入需要付费的第三方工具 |
| 4 | **引用标注出处** — 图片来源、数据来源、文章引用都要标明 |
| 5 | **内容真实诚恳** — 不堆砌技术名词，像一个学生的真实主页 |

每篇文章末尾建议加上合规声明（参考示例文章的做法）。

---

## 📁 文件速查

```
site/
├── hugo.toml              ← 站点配置（标题、菜单、SEO）
├── content/
│   ├── about/index.md     ← 关于我
│   ├── contact/index.md   ← 联系方式
│   ├── projects/          ← 项目展示
│   └── posts/             ← 博客文章
│       ├── aerospace/     ← 航空航天类
│       ├── physics-mechanics/ ← 物理与力学类
│       ├── math/          ← 数学类
│       └── programming/   ← 编程类
├── assets/css/extended/
│   └── custom.css         ← 自定义样式/配色
├── static/images/         ← 静态图片（头像等）
├── content-plan.md        ← 内容补充清单
├── DEPLOY_GUIDE.md        ← 部署教程
└── MAINTENANCE.md         ← 本文件
```

---

> 📝 最后更新：2025年6月 · 有问题看 `DEPLOY_GUIDE.md` 或 `content-plan.md`
