# AI Humanizer & Chinese Rewrite · PlainTone (`dsh-ai-humanizer-chinese-rewrite-plaintone`)

Take the AI tone out of Chinese drafts inside DeepSeek Harness, for the whole draft or sentence by sentence:

- Whole draft: click “Rewrite the whole draft” in the right sidebar and the model you chose in Harness rewrites the body paragraph by paragraph to the end, or ask for it in the chat. Headings, tables, formulas and references stay; numbers, citation marks and the meaning are checked in every paragraph. Word drafts come back as a clean copy and one with tracked changes.
- Model skill: the model runs the bundled CLI to flag sentences that hit PlainTone's readable rules (formulaic openers, signposts like 值得注意的是, sentence-initial connectors like 此外 and 然而, 不仅…还 and 不是…而是 contrasts, empty summaries, dash and lead-in colon overuse, three sentences in a row with one skeleton, translationese, vague attribution, chatbot residue), rewrites only those, and PlainTone checks every rewrite (numbers, quotes, names and masked tokens kept; fewer rule hits than before) before writing the result.
- Output: Word drafts come back as a copy with tracked changes (accept or reject each one in Word or WPS); Markdown and text drafts as a rewritten copy; plus a before/after comparison.
- Right sidebar: a PlainTone card on the “+” page (paste text or pick a draft), a PlainTone button on open .docx / .md / .txt files and a "Try Demo" pill; see the highlighted sentences and reasons, rewrite or keep them by hand, download the result.
- `/plaintone file=<draft>` command.

Detection runs on your computer and needs no model. PlainTone hands your model only the flagged sentences (and one sentence of context on each side), or the body paragraphs when you rewrite the whole draft, with names, phone numbers, ID numbers, e-mail addresses and card numbers replaced by tokens. The skill tells the model not to open the original file itself, but PlainTone cannot stop a model that reads files on its own. A hit means a common pattern, not proof that AI wrote the text. Read the result through before use.

https://zhiyuanv.com/plaintone.html
