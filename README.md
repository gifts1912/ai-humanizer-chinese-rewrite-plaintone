# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese copywriting rewrite: flag machine-written sentences and clichés locally, rewrite only flagged lines to polish style while locking numbers, quotes and names, and export tracked-changes Word.

![PlainTone Live UI Demo](https://www.zhiyuanv.com/gifs/demo-plaintone-en.gif)

## Features

- Highlight sentences with machine-written patterns and say which pattern each one hits
- Rewrite only the flagged sentences; numbers, quotes and names must survive the rewrite
- Output a Word file with tracked changes and a before/after view
- Run the pattern detection locally with rules you can read
- Works on Word, Markdown and plain text

# 去AI味改写与文章润色 · PlainTone

两种用法：把整篇中文稿件按段落重新写一遍，或者逐句标出AI腔和套话，说明原因后只改这些句子，做文案润色并把套话改得更口语化。Word 稿给出带修订痕迹的副本，另给前后对照。命中只说明句子有常见套路，不能证明是不是 AI 写的；结果仅供参考，请通读后再用。

![去AI味·PlainTone 真实界面演示](https://www.zhiyuanv.com/gifs/demo-plaintone-zh.gif)

## Install

```bash
dsh plugin --profile web add dsh-ai-humanizer-chinese-rewrite-plaintone
```

### Claude Code, Codex and Cursor

```bash
npx -y ai-humanizer-chinese-rewrite-plaintone-mcp@latest install
```

The same program also runs as `plaintone mcp` after install. Files stay on this computer.

## 能做什么

- **整篇重写**：想把整篇稿子改得不像机器写的，就在页面上选好稿件、点“整篇重写”，或者对模型说“用 PlainTone 把这篇论文整篇改写”。中间不用再管：正文按段落重新组织，标题、目录、图表题注、公式、表格、参考文献、声明和致谢不动；每段都核对数字、单位、引用标号、公式位置、专有名词和意思，没通过的带着原因重写一次，还不行就只改里面的套话句或保留原文。改完直接给结果：Word 出两份，一份改好的、一份带修订痕迹的，另附对照表，并告诉你换掉了多少字、哪些段落没动、哪几处要看一眼。
- **逐句标出**：按 36 条可读的规则检查每一句：套话开头与连接词（随着…的发展、在当今…时代、综上所述、首先…其次…、句首的“此外”“然而”）、“值得注意的是”“归根结底”类提示语、“无论是…还是…”“既能…又能…”式排比、“不仅仅是…更是…”和“不是…而是…”、空泛拔高（具有重要意义、开启新篇章、赋能）、公众号和小红书里的种草套话与文艺腔（强烈推荐给每一位…、充满了…的气息、遇见更好的自己）、破折号和提示冒号、连续三句同一个骨架、翻译腔（在…方面）、模糊归因（研究表明、专家指出）、聊天腔残留（希望对你有帮助、评论区告诉我）、格式痕迹。每处命中都给出片段、原因和改前改后示例。规则对齐四个 MIT 许可的开源项目（chinese-de-ai-writing、stop-slop-zh、aiwei、deslop），按人写稿和 AI 稿的实测结果取舍；空引子加列表、序号小标题、加粗过多另作整篇提示，不逐句改。
- **先问要不要通读全文**：新模型写的公众号、小红书稿里，多数句子没有固定套话，规则标不出来。标出的句子不多时，智能体会主动建议把全文（个人信息先换成代号）通读一遍，由它提名漏掉的句子并写原因；粘贴在对话里的文字直接读。这些句子标成“模型建议”，编号以 M 开头，和规则命中分开计数，最多补全文的三成（短稿最多 10 句）；改写照样逐条核对，免费额度也照样算。
- **合并重复的句子**：同一段里挨着的几句说的是一件事时，可以合成一句或换个顺序；合并的每一句各算一次免费额度。全部改完后，智能体再把改过的段落通读一遍，找病句和断开的衔接。
- **逐句改时只动标出的句子**：改写由你正在用的模型（或你自己在页面上）完成。PlainTone 逐条核对：数字一个不能少也不能多；引号、书名号里的内容，英文名词，你指定要保留的术语，以及代号都要原样保留；改后命中的规则要比原句少。普通词丢了又没有换成别的说法、整句删掉了有内容的句子，会列出来要模型对照原文确认；多出原稿没有的“她”“他”“我”会退回，明显的病句退回或要求确认。
- **意思不能改反**：“低于”改成“高于”、两个数字对调、“计划”改成“已完成”、“可能”改成“必然”、否定被去掉，这类改写退回并写明哪里反了。拿不准的（比如“不难”改成“容易”）先退给模型，要它对照原文确认后才收；你自己在页面上改的只提醒、不拦。
- **学你的文风（可选）**：存 1–3 篇自己写的旧稿，插件在本机算出句子长短、标点、人称、常用词，再挑几句短例句，以后改写时一起交给模型。只学怎么写，不取旧稿里的事实；照抄旧稿的改写会被退回。随时可以看、可以删。
- **AI 腔指标**：改写前后各算一次每千字命中数、标出的句子占比、句子长短变化，显示“前 → 后”和还剩哪些句子。这些数由本机规则算出。
- **输出**：
  - Word（.docx）：在原文件旁边生成 `<原名>-PlainTone修订.docx`，每处改动是修订（作者 PlainTone），在 Word 或 WPS 的“审阅”里逐条接受或拒绝；整篇重写另有一份直接改好的 `<原名>-改写.docx`。只替换改动的字，格式沿用；落在域、图片或已有修订里的句子不写修订，在对照表里列出。写完会回读核对：接受修订得到改写，拒绝修订还原原文，文件的其他部分逐字节不变。
  - Markdown、纯文本：生成 `<原名>-改写.md` / `.txt`，标题、列表、代码块、链接和行尾保持原样。
  - 都另附 `<原名>-改写对照.md`：每句的原文、命中、改写（删除线和加粗标出差异）。原文件不会被覆盖。
- **AI 生成内容标识**：“本文由 AI 生成/辅助生成”“（AI生成）”“由豆包生成”这类标识不标出、不许改；论文里单独成节的“人工智能使用声明”整节不动；Word 的文档属性等其他部分不动。

支持 .docx、.md、.txt（UTF-8、UTF-16、GBK 或 Big5）和粘贴的文字。旧版 .doc / .wps 请先另存为 .docx；PDF 请先转成 .docx。

## 隐私

规则检测在本机运行，不经模型。逐句改时，交给模型的只有被标出的句子和前后各一句。你要求整篇重写，或让模型补找漏掉的句子时，正文才会分批交给它。存了文风样稿的话，改写时还会带上文风特征和几句短例句，样稿全文不交。交给模型之前，标注了身份的姓名（联系人、作者、记者等）、手机号、身份证号、邮箱、卡号、车牌，以及标注了的微信号、QQ 和地址会换成〔姓名1〕〔手机1〕这样的代号，导出时换回原文。模型要是自己能读文件（Claude Code、DeepSeek Harness 都能），它仍可能绕开插件直接打开原稿，那时原稿里的个人信息会进对话；技能里已要求它不这么做，但插件拦不住。检查记录存在本机 `~/.plaintone/jobs/`，最多保留 30 份；文风样稿存在 `~/.plaintone/voice/`，最多 3 篇。PlainTone 没有自己的模型服务器：在页面上点“整篇重写”时，由你自己的模型来写（DeepSeek Harness 里选的模型、VS Code 自带的模型，或本机已登录的 Claude Code、Codex、Cursor 命令行），用的是你的账号和额度；其余时候 PlainTone 不调用模型。插件会发送匿名使用统计（随机安装编号、操作次数、标出和改写的句数、稿件格式、系统、宿主、版本号、界面语言、免费或 Pro 状态），不含稿件内容和文件名；在 Claude 里不发送。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/plaintone.cjs install` 登记 MCP 服务，对模型说“帮我把这篇稿子去去 AI 味”。工具：`rewrite_document`（整篇重写）、`scan_ai_tone`、`get_rewrite_batch`、`submit_rewrites`、`review_full_text`、`suggest_sentences`、`voice_samples`、`export_rewrite`、`list_tone_rules`、`open_plaintone_panel` |
| DeepSeek Harness | 插件包 `dsh-ai-humanizer-chinese-rewrite-plaintone`：模型技能、原生工具（`plaintone_*`）、打开 .docx/.md/.txt 时右侧栏的 PlainTone 按钮、“体验示例”、`/plaintone file=<稿件>` 指令 |
| 本机页面 | `plaintone serve`：选稿件点“整篇重写”，或粘贴文字点“改写这段文字”，就由你自己的模型一直改到出结果，可以随时停、接着改（找不到能直接用的模型时，页面给一句话，发到对话里即可）；或者只查 AI 腔句子，看高亮和原因，人工改写、保留或删掉，下载结果和对照表；“一键示例”用的是随包的虚构稿件 |
| 命令行 | 见下 |

```sh
plaintone whole 论文.docx --agreed --json  # 整篇重写：给出第一批段落；submit 之后自动给下一批，最后写出文件
plaintone scan 稿件.docx --json [--keep "术语A,术语B"]     # 标出句子，给出第一批（粘贴的文字用 --text "..."）
plaintone submit --job <编号> --rewrites rewrites.json --json  # 交改写，逐条核对（- 表示从标准输入读）
plaintone batch --job <编号> --json                          # 下一批（含被退回的）
plaintone batch --json                                       # 不给编号：接着上次停下的那份（付款后续做用）
plaintone review --job <编号> --agreed --json                # 全文分批给模型通读（个人信息已换代号）
plaintone suggest --job <编号> --sentences 句子.json --json   # 交模型提名的句子：[{"id":"12.2","reason":"原因"}]
plaintone voice add 旧稿.docx | list | show <编号> | remove <编号>  # 文风样稿
plaintone export --job <编号> [--out 路径] --json             # 写结果并回读；不写 --out 就放在原文件旁边，粘贴的文字则直接输出改写后的全文
plaintone rules                                              # 全部规则、原因和示例
plaintone demo                                               # 用虚构示例跑一遍
plaintone list                                               # 最近的记录
```

改写格式：`{"id":"S001","rewrite":"改写后的句子"}`；同一段挨着的几句一起改 `{"ids":["S003","S004"],"rewrite":"替换这几句的文字"}`；删掉空话句 `{"id":"S002","rewrite":""}`；保留原句 `{"id":"S003","skip":true,"note":"原因"}`。被要求对照原文确认的，确认意思没变后加 `"confirm":true` 重交。

## 价格

检查、让模型通读补找都不限次；每天免费改 3 句，整篇重写免费试 1 段。开通 Pro 后整篇重写和逐句改写都不限量，还能导出 Word。付款后自动回到刚才的稿件，接着核对存下的改写；整篇重写回到对话说“继续改完”。

国内 ¥39.9 用一年，微信一次付款，到期不自动续费；海外 $19.9/年，银行卡按年自动续费，可随时取消。以前买断的用户永久有效。价格以 https://zhiyuanv.com/plaintone.html 为准。

## 局限

- 规则只认常见套路，会漏，也会误伤本来就这样写的人；不判断文章是不是 AI 写的。
- 整篇重写改得多不多，要看你用的模型：小模型常常只换几个词（所以页面在 Claude Code 里固定用 Sonnet，在 Cursor 里用 DeepSeek V4.1 Flash；Harness 用你选的模型，VS Code 用编辑器里较强的模型），改动偏少时结果里会提醒，换一个更强的模型再跑一遍。
- 模型写得自然、没有套话的稿子，规则大多标不出来（自测的公众号、小红书样稿只标出约一成），要靠模型通读补找。
- 改写质量取决于你用的模型；插件只核对看得见的事实（数字和汉字写的数量、引语、专有名词、代号）有没有丢、有没有多，普通词丢失和病句只能查出一部分，不判断改得好不好，意思改反能拦下大部分但不是全部，把空话说成具体的事也判断不了，导出前请自己通读。
- 文本框、脚注、页眉页脚里的文字不检查。

## 开源致谢

检测规则、改稿说明和部分文字处理参考或改写自这些 MIT 许可的项目：chinese-de-ai-writing、stop-slop-zh、aiwei、deslop、Humanizer-zh、qu-ai-wei、shuorenhua、pySBD、helan。版权声明和许可原文在随包的 `THIRD_PARTY_NOTICES.txt` 里。

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/plaintone.html

```bash
plaintone --help
```

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass
- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
