# Tender Compliance & Bid Checker · BidMatch (`dsh-tender-bid-checker-bidmatch`)

Check a bid against its Chinese-language tender clause by clause inside DeepSeek Harness:

- Model skill: the model runs the bundled CLI on the tender (PDF, .docx, old .doc) to extract ★ mandatory clauses, qualification and scoring items, find each response in the bid (PDF page, Word section + paragraph), and BidMatch checks every quote word for word before exporting an .xlsx response table and high-risk list.
- Checks without a model: price vs budget / ceiling, upper-case vs figure amount, bid bond, signature pages, bid validity, extra-condition wording.
- Right sidebar: a BidMatch button on open documents and a "Try Demo" pill; check two files, review, confirm by hand and download the xlsx. The page updates when the assistant submits verdicts.
- `/bidmatch tender=<file> bid=<file>` command.

Files are parsed and written on your computer; only the requirements and candidate passages go to your model, with phone numbers, ID numbers, e-mail addresses, account numbers and names masked. OCR scanned PDFs first. Results are a reference and need human review.

https://zhiyuanv.com/bidmatch.html

To open it without a file, click “+” in the right sidebar and pick the **BidMatch** card.
