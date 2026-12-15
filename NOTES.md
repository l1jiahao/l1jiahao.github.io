# 学术主页维护

更新于 2026-11-22。基于 luost26/academic-homepage（MIT）定制。

- 线上：https://argonx.dev（Cloudflare DNS 绑定自定义域名；原 https://l1jiahao.github.io 自动跳转）
- 源码：`l1jiahao/l1jiahao.github.io`，本地 `site-luost26/`。
- 部署：GitHub Pages 从 main 根目录原生构建；保留现有部署方式。
- `../site/` 是早期静态草稿，不是线上源码。

## 风格约定

本人已于 2026-11-07 确认保留当前风格。后续更新遵循 [STYLE_GUIDE.md](STYLE_GUIDE.md)：米白底色与深绿强调、衬线标题、充分留白、紧凑个人信息栏，以及当前研究优先的内容层级。新增论文、研究进展和页面复用现有组件；用户明确提出改版时再调整整体风格。

## 内容入口

| 内容 | 文件 |
|---|---|
| 身份、邮箱、学历与可选 CV / Scholar | `_data/profile.yml`（CV 源文件 `scripts/cv/cv.html`） |
| 首页简介、当前研究、联系区块 | `index.html` |
| 公共布局、导航、SEO | `_layouts/research.html` |
| 个人信息栏、响应式样式 | `_includes/research_profile.html`、`assets/css/research.css` |
| 论文作者显示 | `_data/authors.yml` |
| 论文 | `_publications/<年份>/*.md`（`topic` 决定论文页分组） |
| 动态 | `_news/*.md` |

## 已完成

- 当前主页、论文页和 404 使用 `research` 布局，字体和 CSS 本地加载，不需要客户端 JavaScript。
- 采用浅色背景、深绿强调色、衬线标题与紧凑侧栏。公开联系邮箱使用直接 mailto 链接，禁用 JS 也可用。
- 原模板布局与组件仍保留；`_data/display.yml`、`_data/navigation.yml` 和 `short_bio` 仅供旧模板使用。
- description、canonical、Open Graph 标签、sitemap 和 robots.txt 已配置。
- 7 篇论文均已加入；6 篇使用 DOI，SAVE 使用 OpenReview、arXiv 和公开代码链接。
- 7 张封面均已替换为论文方法图；GRN survey 和 Space Weather 已于 10 月 18 日完成。
- 本科、硕士专业和年份已填充；本人于 11 月 7 日确认两者均为工学，使用 B.Eng. / M.Eng.。
- 学历只在侧栏中简要展示学校、学位和年份；手机端与联系信息并排显示。
- 头像使用本人提供的毕业照，经普通裁剪和缩放导出为 768×768 JPEG，未做 AI 重绘。桌面端位于姓名上方，手机端与姓名并排；路径由 `portrait_url` 配置。
- 统一使用论文署名 Jiahao Li。当前研究为具身智能中的 WAM 记忆与原生长程训练（本人于 11 月 7 日确认可公开此方向）。
- 当前记忆方向工作已到代码实验与初步结果阶段、尚无正式论文（另有一篇 AAAI 2027 一作已接收，主题不同、暂不公开，见下方 2026-12-13 更新）；结合 simulation、robotics benchmarks 与 RL post-training 开展研究与评测。主题插图为装饰，不是方法结构图或实验结果。
- 首屏展示当前方向及 SAVE 一作 / ICLR 2026；首页只精选 SAVE 和 stDiff，全部 7 篇保留在论文页（2026-12-13 起首页改为 AAAI-27 占位卡 + SAVE）。
- 2026-11-21 更新：首页新增 `03 / Technical focus` 行式列表（具身智能与生成建模技术栈），`Background` 顺延为 `04 / Background`；重写 SAVE 首页摘要突出 Latent VAE、OT flow matching 与 multi-condition CFG；为 `stDiff` 与 `IJCAI 2025`（`scConCRL`）补齐组织公开代码链接；侧栏与 `twitter:creator` meta 标签接入 X 账号 `@argonx12`。
- 2026-11-22 更新：为学术主页绑定自定义域名 `argonx.dev`（新增 `CNAME`，更新 `_config.yml` 与 `robots.txt`；Cloudflare 侧配置 DNS-only 解析并在 GitHub Pages 开启强制 HTTPS）；并在 SAVE 论文条目补充独立项目页 `Project Page` 链接（`https://save.argonx.dev`）。
- 2026-11-24 更新：SAVE v0.2.0 发布至 PyPI（`sc-save`），同步更新 SAVE 论文条目摘要及 `PyPI` 链接（`https://pypi.org/project/sc-save/`）。
- 2026-12-13 更新：本人确认一篇**具身方向的 AAAI 2027 一作论文已接收**（主题与记忆方向不同；论文题目和内容暂不公开，公开前不要在仓库或页面写入具体主题）。首页首屏新增第二个成果标记"WAM paper · AAAI 2027 · First author · Accepted · Paper forthcoming"（新增 `.research-proofs` 容器），当前研究区块补一句单独说明，`_news/2026-aaai.md` 只展示年份，`_config.yml` description 同步。记忆方向仍是另一项进行中的工作，阶段保持"初步结果"。论文公开后再加入 `_publications/` 和精选。
- 2026-12-13 求职导向改版（本人确认）：首屏标题改为 "World–Action Models for embodied intelligence."，记忆改为"当前重点"；成果标记 AAAI-27 排第一；`01 / Research agenda` 用 `.agenda-list` 列出 WAM foundations / Long-horizon memory（current focus）/ Post-training & evaluation，阶段线只对应记忆方向；`02 / Selected work` 改为 AAAI-27 纯文字占位卡（`.paper-pending`，不配图）+ SAVE（摘要强调可迁移到 WAM 的能力），stDiff 改为 `selected: false`；`03 / Capabilities` 四行；`04 / Background` 合并硕士与本科经历；联系区去掉 "roles"（本人在职，避免公开求职信号）；侧栏身份改为 "Embodied AI researcher · Industry"（不写雇主）。论文页按主题分组（`topic: embodied / generative / earlier`，分组定义在 `publications.html` front matter），具身组含 AAAI-27 占位行。新增公开版 CV：源文件 `scripts/cv/cv.html`，`scripts/cv/build-cv.sh` 生成 `assets/files/cv.pdf`，`cv_link` 已开启；公开版不写雇主、未公开题目或结果。
- 2026-12-13 技术 SEO 更新：在 `_layouts/research.html` 新增 `Person` + `WebSite` + `ProfilePage`/`CollectionPage` JSON-LD（`sameAs` 自动读取 `_data/profile.yml` 中的 GitHub / X / Hugging Face 及后续启用的 Scholar / ORCID / LinkedIn / Semantic Scholar）；新增 1200×630 编辑风格分享图 `assets/images/og-card.png`（源文件 `scripts/og/og-card.html`，构建脚本 `scripts/og/build-og.sh`）并启用 `og:image` 与 `twitter:card=summary_large_image`；新增 IndexNow 验证文件 `95c783b73386c4e1cd488c269f3f1b93.txt`。
- 2026-12-15 流量统计修复：因 `argonx.dev` 为 Cloudflare DNS-only（未开代理），将 Cloudflare Web Analytics 切换为手动埋点模式并在 `_layouts/research.html` 末尾加入官方 beacon 脚本（token `67bd610b64ca47beb500c24b28ef9ac4`），核心页面与联系入口仍不依赖 JS。
- SAVE 接收日及代码公开日尚未获得精确依据，动态只展示年份。
  `date_precision: year` 隐藏月日；`date: 2026-01-01` 仅用于年度分组。
  GitHub 的仓库创建时间不等于转为公开的时间。

## 论文库

| 年份 | 会议/期刊 | 简称 | 作者位次 | 首页精选 |
|---|---|---|---|---|
| 2026 | ICLR | SAVE | 一作 | 是 |
| 2025 | IJCAI | Conditional causal representation learning | 二作 | 否 |
| 2025 | BIBM | scDiformer | 三作 | 否 |
| 2024 | IEEE/ACM TCBB | Deep learning in GRN inference: a survey | 二作 | 否 |
| 2024 | Briefings in Bioinformatics | stDiff | 二作 | 是 |
| 2022 | Sensors | FR-HEX node deployment | 一作 | 否 |
| 2022 | Space Weather | Energetic electron flux prediction | 三作 | 否 |

首页选择由 `selected: true/false` 控制，用 `selected_order` 排序；精选项需填写
`short_name`、`short_venue`、`author_role` 和 `featured_summary`。`pages` 用于页码；文章编号使用
`pub_post: ", Art. no. ..."`。模板同时支持 volume、number 和 publisher。

## 封面

文件在 `assets/images/covers/`。布局为 600×400 白底、边框和底部会议信息条。
SAVE、IJCAI、stDiff、WSN、GRN survey、Space Weather 使用论文中的方法图；
scDiformer 使用此前提供图片的 panel c。

```bash
python3 -m venv /tmp/paper-cover-venv
/tmp/paper-cover-venv/bin/pip install pymupdf Pillow
/tmp/paper-cover-venv/bin/python scripts/make-cover.py paper.pdf \
  --venue ICLR --year 2026 --out assets/images/covers/cover-save.png
```

可用 `--figure 1 --page 3` 指定图；`--crop 0.34,0,1,1` 可截取 scDiformer 的 panel c。
使用图片时按论文及图像的适用许可处理；不把“方法图”视为自动免版权。

## 本地构建与预览

安装 Homebrew Ruby 3.3 后运行：

```bash
brew install ruby@3.3
./scripts/preview.sh build
./scripts/preview.sh
```

默认预览地址为 `http://127.0.0.1:4000`。脚本为当前进程选择 Ruby，不改系统 Ruby 或 shell 配置。
依赖安装到被忽略的 `vendor/bundle/`，Gemfile.lock 纳入版本控制。
Gemfile 对齐 https://pages.github.com/versions.json 中本项目使用的 Jekyll 3.10.0、
kramdown 2.4.0、kramdown-parser-gfm 1.1.0 和 jekyll-sitemap 1.4.0（2026-11-07 核对）。
预览服务使用 webrick；邮件混淆不依赖 Ruby 插件。

## 后续可选补充

Google Scholar、ORCID、CV 链接目前未填；有真实资料后再开启。精确新闻日期有可靠依据后再细化。

新增资源继续放入 `assets/lib/` 并使用 `relative_url`；用户主页的 `baseurl` 保持为空。
