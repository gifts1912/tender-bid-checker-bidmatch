# Changelog

## 0.1.32 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.29 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.28 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.27 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.26 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.25 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.24 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.23 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.22 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.21 (2026-12-24)

- In DeepSeek Harness, when a conversation reaches the paid step, the payment page now opens beside the chat on that same piece of work, and the answer ends with the price and a link to it. Before, the answer only named a command to run.
- When the free requirements are checked, and next to a partly checked table, the answer ends with a link to check the rest; after paying, the review goes on from there.

## 0.1.20 (2026-12-24)

- Scanned and image pages are now read. Pages of a PDF with no readable text (scanned certificates and sealed pages, and pages where a trading platform turned the Chinese characters into drawings) are recognised on your computer and then checked like any other page; tables with ruled lines keep their cells. A bid that was refused as “a scan” before is now checked. The recognition parts (about 36 MB) are downloaded once, the first time they are needed; your files are never uploaded. The page shows which page is being read; a 78-page scanned bid takes about a minute.
- Pages read this way are named in the result, because a character can be read wrong: check conclusions that rest on them against the original. Photos and handwriting that still cannot be read are named page by page as before.
- Red seals are found by shape on every page that is drawn or scanned, and the text on a seal is no longer mixed into the page text.

## 0.1.19 (2026-12-24)

- Without Pro, a starred heading that has only a name no longer takes one of the 3 free checks; they go to clauses with content.
- The “Free check” mark is readable in dark mode, and the confirm button of the other requirements says that it needs Pro.
- When a step needs Pro, the status line says so plainly instead of “did not work”.


## 0.1.18 (2026-12-24)

- Without Pro, the 3 free checks can only be used on the 3 most important requirements, also when you confirm a verdict by hand. The page lists those three first and marks them “Free check”; the others are marked “Pro”.

## 0.1.17 (2026-12-24)

- The panel judges by itself. After you click Check, BidMatch sends each batch of requirements and candidate passages to the model you already have (DeepSeek Harness's own model, the editor's model in VS Code, or a signed-in Claude Code, Codex or Cursor command line) and shows the verdicts as they arrive. You no longer copy a sentence into the chat. Every quote is still checked word for word; a made-up quote is sent back once and then flagged. You can stop at any time and continue later.
- Fewer things that are not requirements. Procedural clauses of the tender (how to submit, opening and evaluation procedure, complaints) are listed apart as "procedural clauses" and are not checked one by one; duties of the evaluation committee, price formulas, sample wording of bid forms and bare section titles are no longer listed. The exported file has a sheet for the procedural clauses.
- More real requirements found: service and technical requirements written as plain sentences or bullet points, rows of qualification and conformity review tables, signature and seal rules, and documents the tender says you must include.
- Numbers are compared by code. When a requirement says "not less than 256 GB" and the quoted passage says 128 GB, the item is flagged even if the model called it met; units are converted (36 months meets 3 years).
- Three new checks without a model: itemised price arithmetic (quantity × unit price = amount, rows add up to the total), required documents named in the tender's bid forms (bid letter, power of attorney, declarations) that the bid does not mention, and negotiation or quotation prices against the ceiling.
- The model reviews the list of requirements before judging: it adds requirements the rules missed, moves procedural boilerplate to the procedural clauses (nothing is deleted) and brings back real requirements that were filed there. Starred clauses, qualification items and scoring items are never moved by the model.
- Two passes, and the worse verdict wins. Items judged missing are searched again in more passages; items judged met are checked again with a fault-finding eye. A form that was left unfilled no longer counts as an answer, and "not applicable" to a conditional requirement is no longer a negative deviation.
- More checks without a model: the project number, project name and buyer written in the bid against the tender (text left over from another project), red seal images in a PDF, a validity period pledged by reference to the tender, budgets given in a table column or as a "control amount". Amounts are no longer cut in the middle of a number, and document numbers are no longer read as money.
- A bid whose pages are mostly images but still has a few thousand readable characters is checked instead of refused; the unreadable pages are named, and items judged missing say that the answer may be on those pages.
- Candidate passages are longer and there are more of them, so the response column of a long deviation-table row is no longer cut off.
- Without Pro, 3 requirements of each tender are checked free (10 before), the most important first: mandatory ★ clauses, then clauses whose breach makes the bid invalid, qualification items, conformity items, scoring items by points. Listing every requirement, all checks without a model and the export stay free.
- Price: ¥39.9 for one year in mainland China (one payment, no automatic renewal) or $9.9 for one year elsewhere. Earlier lifetime purchases stay valid.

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
