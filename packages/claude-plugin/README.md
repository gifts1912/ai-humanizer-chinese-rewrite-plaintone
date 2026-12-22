# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese rewrite: polish Chinese drafts by flagging machine-written sentences, saying why, and rewriting only those. Numbers, quotes and names are checked; exports Word with tracked changes. Detection runs locally.

## Documentation

This directory package is the declarative skill. Full documentation and the current version: https://zhiyuanv.com/plaintone.html

## Privacy

- Your text stays on your computer. The rules run locally without any model, and check records, which contain sentences from the draft, are kept in `~/.plaintone/jobs/` (at most 30 of them).
- By default Claude receives only the flagged sentences and one sentence on each side. If you ask it to look for sentences the rules missed, it receives the full text in parts. Writing samples you save stay in `~/.plaintone/voice/`; Claude receives a short style profile and a few short example sentences from them. Phone numbers, ID numbers, emails, card numbers and names labelled with a role are replaced with codes first and restored on export.
- The local PlainTone service connects to zhiyuanv.com only for sign-in, purchase, prices and license checks. In Claude it does not report how you use it.
- Full policy: https://zhiyuanv.com/plaintone.html#privacy
