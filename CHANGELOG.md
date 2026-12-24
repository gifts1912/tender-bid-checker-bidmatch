# Changelog

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free use no longer runs out: listing every requirement and the deterministic checks are unlimited, and 10 requirements of each tender are checked free, mandatory (★) clauses first. Checking the others needs Pro. The export is always free: in a partial check, unchecked rows say “未核对（不代表没问题）” and the file name ends in “-部分核对”. The page and every tool say how many requirements were not checked.
- The built-in example is free throughout, including confirming verdicts by hand and the export.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Requirements are no longer lost: the 400-item and 600-character limits are gone, ruled PDF tables are read cell by cell and rows split across pages are joined, and a cell holding many numbered parameters becomes one item each. On eight real tenders, all 168 starred clauses are found (116 before).
- ★ ▲ ※ # marks mean what the tender says they mean (in some provinces ▲ is the mandatory mark), and a mark on a lead-in line also covers the items under it.
- Word files: automatic numbering (including a ★ inside the numbering), merged cells, text boxes, checkboxes and content controls are read. Old .doc files and .docx files saved as .doc now open too.
- Fewer false alarms: tender wording copied into the bid is not taken for an added condition, "万元" table headers and per-lot ceilings and bonds are read correctly, and duties of the buyer or the evaluation committee are not listed as yours.
- The panel shows what to do next, with a sentence to copy for the assistant, and updates by itself when the assistant submits verdicts. Mandatory and qualification items are judged first.
- The English panel is English throughout; only text quoted from your documents stays Chinese.
- New file pickers, clearer errors, long lists shown 100 at a time, and better contrast in dark mode. Review times are shown in local time.
- .txt files saved as GBK by Windows Notepad can be read.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.6 (2026-12-19)

- DeepSeek Harness: the npm package now names its source repository, which the in-app plugin market needs to list it.
- DeepSeek Harness: copying from the panel works, and the welcome strip no longer covers other plugins' strips or the chat box.
- Buying: the buy button and price stay in view in a narrow panel, and you can pay by card inside the panel.
- A notice appears when a newer version is available.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the BidMatch panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, BidMatch no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 tenders, without sign-in. Everything done on the same tender within two hours is one use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `bidmatch install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `bidmatch serve <folder>` uses that folder, and a missing folder is reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China or $19.9 / year elsewhere, with a 7-day free trial for new subscribers. Cancel any time. Earlier one-time purchases remain valid forever. The trial without an account is gone.
- Migrate Official MCP Registry namespace to `com.zhiyuanv/bidmatch` and mirror public repo on GitLab.

## 0.1.0

- First public release. Tender compliance and bid checker: extract starred mandatory clauses, qualification and scoring items from a tender, find each response in your bid with page or section refs, and flag omissions and deviations. Parsed locally.
