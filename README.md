# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese rewrite: flag sentences with machine-written patterns in Chinese text, say why, rewrite only those while numbers, quotes and names are checked, and export Word with tracked changes. Detection runs on your computer.

## Features

- Highlight sentences with machine-written patterns and say which pattern each one hits
- Rewrite only the flagged sentences; numbers, quotes and names must survive the rewrite
- Output a Word file with tracked changes and a before/after view
- Run the pattern detection locally with rules you can read
- Works on Word, Markdown and plain text

# 去AI味改写与文章润色 · PlainTone

逐句标出中文稿件里有 AI 腔的句子，说明命中了哪种模式；只改写这些句子，保留原意和事实；Word 稿导出成带修订痕迹的副本，另给前后对照。命中只说明句子有常见套路，不能证明是不是 AI 写的；结果仅供参考，请通读后再用。

## 能做什么

- **逐句标出**：按 21 条可读的规则检查每一句，分 11 类：套话开头与连接词（随着…的发展、在当今…时代、综上所述、首先…其次…、句首的“此外”“然而”）、“值得注意的是”类提示语、“无论是…还是…”式排比、“不仅仅是…更是…”和“不仅…还…”、空泛拔高（具有重要意义、开启新篇章、赋能）、破折号和提示冒号、连续三句同一个骨架、翻译腔（在…方面）、模糊归因（研究表明、专家指出）、聊天腔残留（希望对你有帮助）、格式痕迹。每处命中都给出片段、原因和改前改后示例。规则对齐两个开源检测脚本（chinese-de-ai-writing、stop-slop-zh），按人写稿和 AI 稿的实测结果取舍；空引子加列表、序号小标题、加粗过多另作整篇提示，不逐句改。
- **只改被标出的句子**：改写由你正在用的模型（或你自己在页面上）完成。PlainTone 逐条核对：数字一个不能少也不能多；引号、书名号里的内容，英文名词，你指定要保留的术语，以及代号都要原样保留；改后命中的规则要比原句少。不通过的退回并写明原因；否定词数量变了会提醒。
- **输出**：
  - Word（.docx）：在原文件旁边生成 `<原名>-PlainTone修订.docx`，每处改动是修订（作者 PlainTone），在 Word 或 WPS 的“审阅”里逐条接受或拒绝。只替换改动的字，格式沿用；落在域、图片或已有修订里的句子不写修订，在对照表里列出。写完会回读核对：接受修订得到改写，拒绝修订还原原文，文件的其他部分逐字节不变。
  - Markdown、纯文本：生成 `<原名>-改写.md` / `.txt`，标题、列表、代码块、链接和行尾保持原样。
  - 都另附 `<原名>-改写对照.md`：每句的原文、命中、改写（删除线和加粗标出差异）。原文件不会被覆盖。
- **AI 生成内容标识**：“本文由 AI 生成/辅助生成”这类标识不标出、不许改；Word 的文档属性等其他部分不动。

支持 .docx、.md、.txt（UTF-8、UTF-16、GBK 或 Big5）和粘贴的文字。旧版 .doc / .wps 请先另存为 .docx；PDF 请先转成 .docx。

## 隐私

规则检测在本机运行，不经模型。插件交给模型的只有被标出的句子和前后各一句；交出去之前，标注了身份的姓名（联系人、作者、记者等）、手机号、身份证号、邮箱、卡号、车牌，以及标注了的微信号、QQ 和地址会换成〔姓名1〕〔手机1〕这样的代号，导出时换回原文。模型要是自己能读文件（Claude Code、DeepSeek Harness 都能），它仍可能绕开插件直接打开原稿，那时原稿里的个人信息会进对话；技能里已要求它不这么做，但插件拦不住。检查记录存在本机 `~/.plaintone/jobs/`，最多保留 30 份。PlainTone 本身不调用任何模型。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/plaintone.cjs install` 登记 MCP 服务，对模型说“帮我把这篇稿子去去 AI 味”。工具：`scan_ai_tone`、`get_rewrite_batch`、`submit_rewrites`、`export_rewrite`、`list_tone_rules`、`open_plaintone_panel` |
| DeepSeek Harness | 插件包 `dsh-ai-humanizer-chinese-rewrite-plaintone`：模型技能、打开 .docx/.md/.txt 时右侧栏的 PlainTone 按钮、“体验示例”、`/plaintone file=<稿件>` 指令 |
| 本机页面 | `plaintone serve`：选稿件或粘贴文字开始检查，看高亮和原因，人工改写、保留或删掉，下载结果和对照表；“一键示例”用的是随包的虚构稿件 |
| 命令行 | 见下 |

```sh
plaintone scan 稿件.docx --json [--keep "术语A,术语B"]     # 标出句子，给出第一批（粘贴的文字用 --text "..."）
plaintone submit --job <编号> --rewrites rewrites.json --json  # 交改写，逐条核对（- 表示从标准输入读）
plaintone batch --job <编号> --json                          # 下一批（含被退回的）
plaintone export --job <编号> [--out 路径] --json             # 写结果并回读；不写 --out 就放在原文件旁边，粘贴的文字则直接输出改写后的全文
plaintone rules                                              # 全部规则、原因和示例
plaintone demo                                               # 用虚构示例跑一遍
plaintone list                                               # 最近的记录
```

改写格式：`{"id":"S001","rewrite":"改写后的句子"}`；删掉空话句 `{"id":"S002","rewrite":""}`；保留原句 `{"id":"S003","skip":true,"note":"原因"}`。

## 免费和 Pro

| | 免费 | Pro |
| --- | --- | --- |
| 检查、看原因和规则 | 不限次 | 不限次 |
| 改写并核对 | 每天 3 句 | 不限句数 |
| 导出 Markdown、纯文本和对照表 | 可以 | 可以 |
| 导出带修订的 Word 和对照表 | 不可以 | 可以 |

## 局限

- 规则只认常见套路，会漏，也会误伤本来就这样写的人；不判断文章是不是 AI 写的。
- 不做“降 AI 率”、对抗 AIGC 检测、论文降重，不承诺任何检测结果。
- 改写质量取决于你用的模型；插件只核对看得见的事实（数字和汉字写的数量、引语、专有名词、代号）有没有丢、有没有多，不判断改得好不好，也判断不了改写有没有换了意思、把空话说成了具体的事。
- 文本框、脚注、页眉页脚里的文字不检查。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-ai-humanizer-chinese-rewrite-plaintone
```

### Claude Code, Codex and Cursor

```bash
npx -y ai-humanizer-chinese-rewrite-plaintone-mcp@latest install
```

The same program also runs as `plaintone mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/plaintone.html

```bash
plaintone --help
```
