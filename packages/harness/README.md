# AI Humanizer & Chinese Rewrite · PlainTone (`dsh-ai-humanizer-chinese-rewrite-plaintone`)

**Chinese drafts written with AI often carry stock openers, empty summaries, and rigid parallel patterns — yet asking an LLM to rewrite the file directly risks dropping numbers, flipping meanings, or breaking Word formatting.**

**PlainTone** brings local pattern detection, strict fact/number verification, and native Word tracked-changes export directly into **DeepSeek Harness**:

![PlainTone Chinese AI Humanizer & Tracked-Changes Workflow](https://www.zhiyuanv.com/gifs/concept-plaintone-en.gif)

## Quick Start in DeepSeek Harness

1. **Ask in Chat**: Tell the agent *"Use PlainTone to remove AI-sounding phrases from this draft"* or *"Rewrite the whole paper with PlainTone"*. The bundled skill and native `plaintone_*` tools scan, rewrite, verify every number and quote, and write the output files automatically.
2. **Document Preview Toolbar**: Open any `.docx`, `.md`, or `.txt` file in DeepSeek Harness and click **PlainTone** in the top-right preview toolbar to open the side-by-side review panel with before/after AI-tone metrics and inline diffs.
3. **Right Sidebar `+` Card & 1-Click Demo**: Open a new tab in the right sidebar and pick **PlainTone AI humanizer** (or click **Try Demo** on the welcome pill), paste text or pick a workspace draft, or run `/plaintone file=<draft>`.

## Key Capabilities & Verification Guardrails

| Stage | What PlainTone Checks Locally |
| :--- | :--- |
| **Two Modes** | **Whole-draft rewrite** (rewrites body paragraphs while preserving headings, TOC, captions, formulas, tables, and references) or **Sentence-by-sentence polish** (36 readable local rules flag formulaic openers, signposts like `值得注意的是`, empty summaries, translationese, and chatbot residue) |
| **Fact & Number Guardrails** | Verifies every number, percentage, date, quoted phrase, book title, English term, and custom preserved term — rewrites that drop or invent numbers are rejected automatically |
| **Meaning & Personal Voice** | Blocks polarity flips (*below → above*, *planned → completed*); optionally learns sentence rhythm and vocabulary from 1–3 of your own past texts locally without copying facts |
| **Local PII Tokenization** | Pattern detection runs 100% on your computer; names, phone numbers, IDs, emails, and card numbers are replaced with tokens like `〔姓名1〕` before reaching your model and restored on export |
| **Word Tracked Changes** | `.docx` drafts export `<name>-PlainTone修订.docx` (accept or reject each revision in Word or WPS, with automatic round-trip XML verification) plus `<name>-改写对照.md`; original files are never overwritten |

> Note: A rule hit indicates a common stock pattern, not proof of AI authorship. Always read the draft through before final use.

- **Website & Documentation**: https://zhiyuanv.com/plaintone.html
