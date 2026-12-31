# Changelog

## 0.3.29 — 2026-12-31

同一文件内容和保留词在十分钟内重复扫描时单独计数，每次扫描仍保留独立的编辑任务。

## 0.3.28 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.3.26 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.3.25 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.3.24 - 2026-12-30

- Stop retries on account or balance errors and preserve progress for temporary failures.

## 0.3.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.3.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.3.20 (2026-12-28)

- Read more Windows UTF-16 drafts and keep file extensions on long upload names. Resume unfinished whole-draft rewrites from history and handle JSON replies surrounded by citations.

## 0.3.19 (2026-12-26)

- Account panel, upgrade dialog, checkout views and CLI stop messages now present streamlined annual pass and overseas subscription terms without in-panel self-service refund controls or 7-day refund notices.
- DeepSeek Harness: enriched the plugin showcase with animated workflow previews, screenshot gallery metadata (`screenshots.json`) and root `cordis.patch.yml` bundle discovery, and synchronized `<html lang="en">` when running in English environments.
- Updated VS Code Marketplace categories for clearer discovery under AI, Linters and Formatters.

## 0.3.18 (2026-12-25)

- Fixed: whole-draft rewriting hardly worked on drafts written as lists (work summaries, plans, sales reports). List items that are full sentences are now rewritten like paragraphs; their numbers and bold labels stay as they are. Before, such a draft was refused, or its few marked sentences were turned down until the original was kept.
- Single sentences left in a whole-draft rewrite now come with their own instructions, which name the words that have to go.
- Fewer good rewrites are turned down: 有没有提升, 未见增加, 比短期研究高 are no longer read as the opposite, and 同比 may be written out as 比去年.
- The anonymous usage counts now include why a rewrite was turned down (five categories) and whether a whole-draft run failed. They hold no text and no file names.
- Fixed: in the DeepSeek Harness desktop app, syncing a website payment first said "popup blocked". The browser now opens at once.
- After paying, a check for Pro that fails (a dropped connection, for example) is repeated within seconds instead of a minute.
- Fixed: with two PlainTone panels open in DeepSeek Harness, the same draft was rewritten twice after paying, using more of your model quota.
- Fixed: on a slow start, the example or the automatic check could cover a rewrite you had just started, hiding its progress and the payment window.
- Opening a second draft while another is being rewritten now shows the second one, with a link back to the first. Both can be rewritten at the same time.
- Fixed: in Word drafts, a bold label that ends with a full stop (“第一，梳理理论基础与文献。”) was rewritten with its paragraph, and the bold could spread into the text. Bold labels at the start of a paragraph now stay as they are.
- Narrow panels no longer scroll sideways, the progress count leaves out paragraphs with sentences still to do, and more of the English interface is in English.
- DeepSeek Harness: PlainTone has a card on the "+" page of the side panel that says what it does. Several plugins now share one welcome message, and a session moved into its Git worktree keeps PlainTone on the right folder.
- With pasted text, the main button now reads "Rewrite this text".

## 0.3.17 (2026-12-25)

- Fixed: exporting a Word draft in which nothing had been rewritten asked for Pro, and after paying gave a file equal to the original. Now nothing is charged and nothing is written; you are told to rewrite first. An AI assistant uses the free rewrites before it offers the export.
- Fixed: a whole-draft rewrite skipped paragraphs of a single sentence, so posts written one sentence per paragraph were hardly changed. They are now rewritten like any other paragraph. Very short lines and lines that introduce a list stay as they are.
- The whole-draft result no longer says "0 of 0 parts" or suggests a stronger model when a draft has no paragraph to rewrite.
- Fixed: on Windows, commands run inside an agent's sandbox could fail because PlainTone's folder is read-only there. They now use a temporary folder, and the panel finds the draft that stopped there.
- Fixed: in DeepSeek Harness a second PlainTone tab could open when the free paragraph was done.
- Fixed: DeepSeek Harness sometimes reloads the panel by itself, most often on Windows. The panel used to check the draft again from the start, losing sight of a running or finished rewrite and of the payment window. It now returns to the same draft, its progress or result, and the open payment window; after paying it goes on with the step that was waiting.
- A one-sentence paragraph that keeps its stock phrase after a rewrite is no longer counted as rewritten; it is written again.
- Clearer messages for an empty file and for a model that cannot be reached; the previous draft's result is hidden when a new file cannot be read.

## 0.3.16 (2026-12-24)

- Removed: rewriting only the paragraphs marked in an AI-detection report. PlainTone improves how a text reads; it does not work from detection reports. Rewriting a whole draft or single sentences is unchanged.

## 0.3.15 (2026-12-24)

- Labels that say a text was made with AI are now kept in more forms: with a tool's name (本文由 DeepSeek 生成, 由豆包AI生成), in brackets (（AI生成）) and on a line of their own. Before, some of these could be rewritten.
- A section such as “人工智能使用声明” is left exactly as it is, wherever it stands in the paper. Before, a whole-draft rewrite could change it when it came before the references.
- PlainTone is for improving how a text reads. Its instructions for AI assistants no longer offer to lower an AI-detection rate.

## 0.3.14 (2026-12-24)

- When a rewrite started in an AI chat stops at a paid step, the reply now says where it stopped, how much of the draft is left and the price, with one link to open Pro and finish the draft. In DeepSeek Harness the side panel opens by itself on that draft, with the Pro window showing.
- Opening the panel while a draft is waiting shows the Pro window once. Closing it leaves a reminder bar; "Not now" hides the bar and you are not asked about that draft again.
- The Pro window says how much of this draft is left and what you get after paying. The price and the refund note appear once.
- After paying, the stopped draft is finished without another click.
- A Pro window that opens by itself no longer takes the keyboard away from the box you are typing in.
- Prices, the free amounts and what needs Pro are unchanged.

## 0.3.13 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.3.12 (2026-12-23)

- Whole-draft rewriting changes much more of each paragraph: the model gets one paragraph at a time in DeepSeek Harness (three elsewhere) and clearer instructions to write it again instead of polishing it.
- After writing a paragraph, the model compares it with the original point by point and corrects what it got wrong: a claim tied to the wrong thing, a lost condition, a changed degree of certainty, a broken sentence. Only small corrections are taken, so the paragraph does not drift back to the original wording.
- More paragraphs are written at once and nobody waits for the slowest one: a 17,000-character paper that did not finish in 14 minutes now takes about 16 with the extra comparison included.
- A timeout or a dropped connection no longer stops the run at once: the same paragraph is asked again up to three times.
- In DeepSeek Harness the whole draft is always rewritten by DeepSeek Flash, whichever model the chat uses: V4 Pro took more than twice as long and changed less. With another provider's models, the one chosen in the chat is used.
- Page references inside citations, like "p. 25", are kept as written, and half-width brackets stay half-width.
- Fixed two false alarms of the meaning check (大于 1 的因子有 7 个 → 7 个因子大于 1; 延长了 0.3 ms → 多 0.3 ms).
- Fixed on the page: the Stop button no longer stays next to the finished result.

## 0.3.11 (2026-12-23)

- New: rewrite the whole draft. Say "rewrite this paper with PlainTone" once; the body is rewritten paragraph by paragraph while headings, tables, formulas, captions and references stay. Numbers, units, citation marks, terms and the meaning are checked in every paragraph; one that fails twice keeps its original text. Word drafts come back as a clean copy and one with tracked changes.
- New: give it a PaperPass AIGC report (the Word version with coloured text, or the offline web version) and only the marked paragraphs are rewritten. The report is read on this computer.
- One paragraph a day of a whole-draft rewrite is free, to see the result first; the rest is part of Pro. The price is unchanged.
- The page has a "rewrite the whole draft" button that does all of it: your own model rewrites the draft to the end (the one chosen in DeepSeek Harness, the editor's own model in VS Code, or a signed-in Claude Code, Codex or Cursor command line), with progress, a stop button and a way to continue. Drafts picked from the workspace are written next to the original. When no model can be called directly, the page gives one line to send in the chat.
- After paying in the page, the rest of the draft is rewritten without another click.
- The notes about detection services under the figures, in the Pro window and in the replies are gone; the figures just say they come from local rules.
- Slogans such as 携手共进 and 谱写崭新篇章 are now flagged. Removing 不可或缺 or 无缝 no longer brings a warning about a lost negation.
- Deleting a whole paragraph in a Markdown or text file no longer leaves extra blank lines or an empty bullet.

## 0.3.10 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.
- Rewrites read more naturally: your agent gets clearer writing guidance, can merge neighbouring sentences that say the same thing, and reads the changed paragraphs once more before exporting.
- When the rules flag few sentences, your agent now offers to read the whole draft and look for what they missed. Text you pasted into the chat is read right away.
- New checks: ordinary words that disappeared without a replacement, a "she", "he" or "I" the draft never used, and broken sentences.
- Fixed: when a second version of an accepted rewrite failed the checks, the accepted one was lost.
- Fixed: some agents (Claude Code, for one) never saw the writing guidance, the free limit, the price and the offer to read the whole draft, because they only pass on structured results.
- The full text of a file only reaches your agent after you agree. Pasted text needs no question.
- Fixed on the page: a half-typed rewrite is no longer lost when you submit another sentence, and a rewrite that is sent back stays open for editing.
- Fixed on the page: pasting text after picking a file now checks the pasted text; double-clicking a button counts once; record times are local; sentences sent back are no longer counted twice.
- Fixed: a rewrite that says something was done "as planned" (按计划做完了) was sent back as if it had not happened yet.
- The page follows the editor's light or dark theme in VS Code, scrolls to the result after a check, says where an export went, and has clearer buttons in dark mode.

## 0.3.9 (2026-12-22)

- The anonymous usage counts now include how many sentences were flagged, accepted, sent back or kept, the kind of draft (Word, Markdown, text or pasted), and how often a free limit was reached. Never the text or the file name. In Claude no counts are sent.

## 0.3.8 (2026-12-22)

- Fixed: where the app does not let PlainTone write to your home folder (a sandboxed agent, for example), signing in with a correct code looked like a failure and Pro stayed off. The sign-in is now kept in a private temporary folder, or in memory, and the account panel tells you when it may not last.
- Rewrites that turn the meaning around (higher/lower, swapped numbers, will/already) are sent back; unclear ones are checked against the original.
- 36 detection rules instead of 21, and your model can point out sentences the rules miss.
- Your writing style: keep up to 3 of your own older pieces, on this computer only, for rewrites to follow.
- Before and after figures for the draft. They are not the detection rate of CNKI or any other service.
- After paying you are back at the draft you were working on.
- The WeChat transaction ID field no longer says every ID starts with 42000.

## 0.3.7 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.3.6 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.3.5 (2026-12-19)

- DeepSeek Harness: the npm package now names its source repository, which the in-app plugin market needs to list PlainTone.

## 0.3.4 (2026-12-18)

- The page follows the host's light or dark colours.
- Fixed: in the English account panel a long subscribe button made the panel scroll sideways.
- Free and paid users both see suggestions; which tool, the wording and the timing are set on the server.
- Suggestions of other Yunfan tools now come from the server and only appear at a pause: right after you finish something, or once a result has been on screen for a while. Never while you are typing or a dialog is open. The card is smaller, uses the host's light or dark colours, and its menu has "Don't recommend this product".
- The account panel lists "More tools", and stays inside the window in narrow panels.
- DeepSeek Harness: the plugin now updates itself when a new version is out; elsewhere a small note says a newer version is available.
- DeepSeek Harness: welcome hints from several Yunfan plugins share one corner, one at a time, instead of covering each other and the panel.
- Paying by card: the card form opens inside the panel, and the buy button is always in view.

## 0.3.3 (2026-12-17)

- Fixed: the PlainTone panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).

## 0.3.2 (2026-12-17)

- No usage statistics are sent when PlainTone is used in Claude (Claude Code or Claude Desktop). Other apps still send the anonymous counts; `PLAINTONE_DISABLE_TELEMETRY=1` or `DO_NOT_TRACK=1` turns them off everywhere.
- The Claude plugin links to PlainTone's own privacy policy.

## 0.3.1 (2026-12-17)

- Pricing: Pro is sold by the year. ¥39.9 for one year in mainland China, paid once and not renewed automatically; $19.9 a year by card elsewhere, cancel any time. Full refund within 7 days. Whoever bought Pro before keeps it for good.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- The detection rules now follow two open-source detectors, chinese-de-ai-writing and stop-slop-zh, and were picked by measurement on public human and AI texts. New: sentence-initial 此外 / 然而 / 同时, 不仅…还…, 扮演…角色, 在…方面, and three sentences in a row with one skeleton.
- No longer flagged, because people write them more often than AI does: four-character phrases in a row, idiom stacking, short triplets, and a question followed by its answer.
- The summary also reports patterns of the whole draft (empty lead-ins before lists, numbered headings, too much bold). These are for reference and need no rewrite.
- Sentences are no longer cut inside quotes, book titles or parentheses, such as 《摔跤吧！爸爸》.
- Big5 and UTF-16 text files are read correctly; before, Big5 came out garbled and UTF-16 was refused.
- Number plates and labelled WeChat IDs, QQ numbers and addresses are masked before text reaches the model.
- Rule examples no longer show rewrites that add facts the original does not have.
- Fixed: `plaintone install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `plaintone serve <folder>` uses that folder, and a missing folder is reported instead of ignored.
- Fixed: `scan` reports extra files instead of ignoring them.

## 0.2.1 (2026-12-16)

- Fix: `npx ai-humanizer-chinese-rewrite-plaintone-mcp` starts on macOS and Linux again; the npm package was missing its Node launcher line.

## 0.2.0 (2026-12-16)

- Pricing: Pro is a one-time purchase again, ¥19.9 in mainland China and $5 elsewhere, with a full refund within 7 days.
- Checking a draft is now free without limit. Without Pro you can also rewrite 3 sentences a day and export Markdown and plain text; more rewrites and Word export with tracked changes need Pro.
- Word revisions are written with the open-source @usejunior/docx-core: soft hyphens are no longer lost, and sentences that share a run with a footnote or a picture can be rewritten.
- Nested lists and list continuations in Markdown are checked; Chinese percentages and fractions (百分之三十, 三分之二) must survive a rewrite; more phone number formats are masked.
- The page works right away when the billing service is slow or offline; buttons no longer wait for the account check.
- The negation reminder no longer fires on words such as 不仅, 未来 or 非常, or when a sentence is deleted. File errors say what is wrong in plain words.

## 0.1.1 (2026-12-14)

- Pricing: PlainTone Pro is now a subscription. ¥3.9 / month through WeChat Pay in mainland China, $19.9 / year by card elsewhere, renewed automatically until cancelled. New subscribers get a 7-day free trial after signing in and confirming the subscription; the first charge comes 7 days later. The no-account trial on this computer is gone, and so is the one-time purchase. Earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/plaintone` and mirror public repo on GitLab.

## 0.1.0

- First public release. AI humanizer and Chinese rewrite: flag sentences with machine-written patterns in Chinese text, say why, rewrite only those while numbers, quotes and names are checked, and export Word with tracked changes. Detection runs on your computer.
