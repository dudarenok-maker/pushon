# Release notes

Google Play's **"What's new"** field is capped at **500 characters per
language**. A full app overview belongs in the store listing
([`docs/store-assets/README.md`](store-assets/README.md)); these notes are the
short, per-release summary that fits the limit. Paste the fenced block into the
release's **Release notes** field.

## 1.1.0 — first beta feedback round

Build with `node scripts/build-release.mjs`, never a bare
`flutter build appbundle`: the script passes `--build-number` (minutes since
epoch), which is what keeps the version code strictly increasing. The `+N` in
`pubspec.yaml` is a placeholder the script overrides — building without it
produces a version code of `2`, far *below* the published build, and Play
rejects the upload.

```
What's new

• Your whole week at a glance — a progress bar shows what you've banked and what's still to go
• Tap the dial to log a set, not just the button
• Bigger, clearer text everywhere — and it now follows your system font size
• Finished days are green with a tick; red no longer means "done"
• A colour key on the calendar, so every day state is obvious
• Fixed text overlapping on the summary screen at larger font sizes

Thanks for the feedback — keep it coming!
```

## 1.0.0 — Public Beta

```
PushOn — Public Beta 🎉

Build a push-up habit that sticks — free, private, and fully offline. No account, no ads.

• Set one weekly target; PushOn splits it into daily goals that shift week to week
• Log a set in two taps and watch your daily ring fill
• A streak that pauses (never breaks) on rest days
• Calendar, weekly summary, badges and personal bests
• Gentle reminders, only in your waking hours

This is our first public build — please send bugs and ideas. Thanks for testing!
```
