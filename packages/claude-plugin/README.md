# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese rewrite: flag sentences with machine-written patterns in Chinese text, say why, rewrite only those while numbers, quotes and names are checked, and export Word with tracked changes. Detection runs on your computer.

## Documentation

This directory package is the declarative skill. Full documentation and the current version: https://zhiyuanv.com/plaintone.html

## Privacy

- Your text stays on your computer. The rules run locally without any model, and check records, which contain sentences from the draft, are kept in `~/.plaintone/jobs/` (at most 30 of them).
- Claude receives only the flagged sentences and one sentence on each side. Phone numbers, ID numbers, emails, card numbers and names labelled with a role are replaced with codes first and restored on export.
- The local PlainTone service connects to zhiyuanv.com only for sign-in, purchase, prices and license checks. In Claude it does not report how you use it.
- Full policy: https://zhiyuanv.com/plaintone.html#privacy
