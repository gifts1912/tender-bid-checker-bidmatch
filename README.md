# Tender Compliance & Bid Checker · BidMatch

Tender compliance and bid checker: extract starred mandatory clauses, qualification and scoring items from a tender, find each response in your bid with page or section refs, and flag omissions and deviations. Parsed locally.

## Features

- Extract starred mandatory clauses, qualification items and scoring items from a tender
- Locate the response to each requirement in your bid: page number in PDFs, section and paragraph in Word files
- Flag missing responses and negative deviations before submission; quotes are checked word for word against the bid
- Export a clause-by-clause response table and a high-risk list
- Files are parsed and written on your computer; only the needed passages go to your model, with personal details masked

# 标书检查与投标文件响应核对 · BidMatch

投标前，按招标文件逐条核对投标文件：哪些★号条款、资格项、评分项已经响应，哪些漏答或负偏离，哪些情形可能导致投标无效。结论仅供参考，需人工复核。

## 能做什么

- **抽要求**：从招标文件抽出★号实质性条款、资格项、符合性要求、评分项（带分值）、采购需求 / 技术参数 / 商务要求章节里逐条编号的参数（如“容量不小于20TB”，即使没有★▲），以及其他“必须 / 应当 / 不得 / 否则投标无效”条款，并标明每条在招标文件里的出处。
- **定位响应**：每条要求在投标文件里找出最多 3 段候选内容。PDF 标页码；Word 文件本身没有页码（页码要等 Word 排版后才有），所以标“章节标题 + 第 N 段”，表格标“表 t 第 r 行”。
- **判断与核对**：由你正在用的模型判断每条是已响应、正偏离、负偏离、漏答还是无法判断，并引用投标文件原文。BidMatch 在投标文件里逐字查找引用：找不到的、抄自招标文件的、判了已响应却没有引用的，都会退回（标为“证据不符”）。
- **不经模型的检查**（依据财政部令第 87 号第五十九条、第六十三条）：报价是否超过预算或最高限价；报价大写与小写、前后是否一致；投标保证金；投标函、授权委托书等签字盖章页；投标有效期；“运费另计”之类的附加条件用语。
- **导出**：一个 .xlsx，含响应对照表、高风险清单、确定性检查、说明四张表。写出后会回读核对。打印时横向 A4、按页宽缩放，每页重复表头并带页码。

支持 .pdf（要有文字层）、.docx、.txt、.md。扫描件会被拒绝，并提示先 OCR（WPS、Acrobat 的“文字识别”）；投标文件里个别页是图片时，会在高风险清单里点名那一页。旧版 .doc / .wps 请先另存为 .docx。

## 隐私

文件在本机解析和生成；只把必要的片段（要求原文和候选段落）交给你正在用的模型。交出去之前，手机号、身份证号、邮箱、银行账号，以及标注了身份的人名（法定代表人、联系人、项目经理等），都会换成〔姓名1〕〔手机1〕这样的代号；导出的表格里再换回原文。核对记录存在本机 `~/.bidmatch/reviews/`，最多保留 30 份。BidMatch 本身不调用任何模型。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/bidmatch.cjs install` 登记 MCP 服务，对模型说“帮我核对这份投标文件”。工具：`prepare_bid_review`、`get_review_batch`、`submit_bid_verdicts`、`export_response_table`、`extract_tender_requirements`、`check_bid_basics`、`open_bidmatch_panel` |
| DeepSeek Harness | 插件包 `dsh-tender-bid-checker-bidmatch`：模型技能、右侧栏页面、`/bidmatch tender=<招标文件> bid=<投标文件>` 指令 |
| 本机页面 | `bidmatch serve`：选文件开始核对、看结论、人工确认、下载 xlsx；“体验示例”用的是随包的虚构标书 |
| 命令行 | 见下 |

```sh
bidmatch prepare --tender 招标文件.pdf --bid 投标文件.docx --json   # 抽要求、检查、第一批待判断
bidmatch verify --review <编号> --verdicts verdicts.json --json     # 交结论，逐字核对引用
bidmatch batch --review <编号> --json                               # 下一批（含被退回的）
bidmatch export --review <编号> --out 响应对照表.xlsx                # 导出；不写 --out 就放在投标文件旁边
bidmatch extract --tender 招标文件.pdf                              # 只抽要求
bidmatch check --tender 招标文件.pdf --bid 投标文件.pdf              # 只跑确定性检查，有不通过时退出码 1
bidmatch demo                                                      # 用虚构示例跑一遍
```

结论格式：`{"id":"R001","verdict":"responded|positive_deviation|negative_deviation|missing|unclear","quotes":["投标文件原文"],"note":"理由"}`。

## 局限

- 要求靠规则抽取，格式不规范的招标文件可能漏条或分错类；请对照招标文件的“实质性要求”“资格要求”“评分办法”章节复核。
- 分包项目的报价检查只能提示多个金额，需人工按包号对应。
- PDF 表格按文字间距切列，复杂表格可能被拆成段落。
- 不写标书，不做报价，不保证不会废标。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-tender-bid-checker-bidmatch
```

### Claude Code, Codex and Cursor

```bash
npx -y tender-bid-checker-bidmatch-mcp@latest install
```

The same program also runs as `bidmatch mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/bidmatch.html

```bash
bidmatch --help
```
