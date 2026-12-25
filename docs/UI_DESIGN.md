# zCaption-BLIP - UI Design

All eight window demos use Lazarus + FPC + LCL with the Z-Studio 2.10 text-design workflow: the window is described in a real `.lfm` design file (`object T...: T...Form ... end`), paired with a `.pas` unit that only holds fields, event handlers and bindings (`{$R *.lfm}`). No window creates standard controls in code.

## Shared shell

- Form size: 1240x840 (Diag 1180x800, DetailLadder 1240x860, FastSnap 1180x800); `BorderStyle = bsSingle`, `Position = poScreenCenter`.
- Font: `Microsoft YaHei UI`; body text `Font.Height = -16` (12 pt), window title `-28` (bold), badge `-15`, header purpose line `-16` (wrapped, `WordWrap = True`).
- Header panel `PnlHeader` (height 160) hosts `PaintBoxHeader` (`OnPaint` paints the family gradient via `PaintCapHeader(PaintBox, Style)`), `LblTitle`, `LblBadge` ("BLIP · LingoFuse ipc:caption") and `LblPurpose` (purpose + click path).
- Content panel `PnlMain` (`Align = alClient`) hosts a top action bar `PnlBar`, the working area and a right-hand `MemoLog` run log.
- Theme unit: `demos/pascal/common/CaptionGui.Theme.pas`, style **Paperlight Editorial** - background RGB(250,247,241), card RGB(255,253,249), ink RGB(38,34,30), border RGB(226,216,200), header gradient RGB(44,40,38) → RGB(110,72,52), accent RGB(214,72,58).
- Shared demo core: `demos/pascal/common/CaptionGui.Core.pas` (service ensure/attach, client helper, JSON result writer, screenshot capture, image listing, log writer) and `CaptionDemo.Kit.pas`.
- Resource strings live in code constants; `.lfm` files carry captions and layout, so the window can be opened and edited in any LCL designer.

## Window inventory

### _1811_BLIP_Studio - Single-image caption workbench

- Design file: `demos/pascal/_1811_BLIP_Studio/CapBLPStudio.lfm`; code `CapBLPStudio.pas` (class `TBLPStudio`); boot `_1811_BLIP_Studio.lpr`.
- Title: `BLIP Paperlight · 单图描述工作台 / Studio`
- Purpose: Turn one photo into one plain sentence with the local caption model (no LLM).
- Click path: 1. [Browse image...] or keep the sample photo; 2. pick the model in [Model] (all models of this repository run the single caption task); 3. click [Describe]; 4. read caption, timings and model info on the right. --auto describes once and writes _result.json + screenshot.
- Screenshot: `demos/screenshots/1811_blip_studio.png`
- Real run: passed 1/1 assertions

### _1812_BLIP_FastSnap - Fast snap streak

- Design file: `demos/pascal/_1812_BLIP_FastSnap/CapBLPFastSnap.lfm`; code `CapBLPFastSnap.pas` (class `TBLPFastSnap`); boot `_1812_BLIP_FastSnap.lpr`.
- Title: `BLIP Paperlight · 快拍连击 / FastSnap`
- Purpose: Shows the instant "photo in, sentence out" feel in large type; step photo by photo or snap them all.
- Click path: 1. images load from the folder; 2. click [Next] or [Snap all]; 3. read the big caption on the right and the per-image log below. --auto snaps everything.
- Screenshot: `demos/screenshots/1812_blip_fastsnap.png`
- Real run: passed 2/2 assertions

### _1813_BLIP_Batch - Batch describe queue

- Design file: `demos/pascal/_1813_BLIP_Batch/CapBLPBatch.lfm`; code `CapBLPBatch.pas` (class `TBLPBatch`); boot `_1813_BLIP_Batch.lpr`.
- Title: `BLIP Paperlight · 批量描述队列 / Batch`
- Purpose: Caption every image of a folder and collect the sentences in one grid.
- Click path: 1. [Browse folder...] to choose a folder (default demos\assets); 2. pick model; 3. click [Describe all]; 4. read caption / ms / status per row, log on the right. --auto runs the whole folder.
- Screenshot: `demos/screenshots/1813_blip_batch.png`
- Real run: passed 2/2 assertions

### _1814_BLIP_Compare - Same-image model comparison

- Design file: `demos/pascal/_1814_BLIP_Compare/CapBLPCompare.lfm`; code `CapBLPCompare.pas` (class `TBLPCompare`); boot `_1814_BLIP_Compare.lpr`.
- Title: `BLIP Paperlight · 同图多模型对比 / Compare`
- Purpose: Send one photo to every model of this repository (one caption run per model) and compare.
- Click path: 1. keep or pick the comparison photo; 2. click [Run all comparisons]; 3. read model / task / ms / caption per row. --auto runs every combination.
- Screenshot: `demos/screenshots/1814_blip_compare.png`
- Real run: passed 2/2 assertions

### _1815_BLIP_Gallery - Gallery browser

- Design file: `demos/pascal/_1815_BLIP_Gallery/CapBLPGallery.lfm`; code `CapBLPGallery.pas` (class `TBLPGallery`); boot `_1815_BLIP_Gallery.lpr`.
- Title: `BLIP Paperlight · 图库浏览描述 / Gallery`
- Purpose: Browse a folder as a small gallery and caption the photo you select.
- Click path: 1. click an image in the left list; 2. preview it in the middle; 3. click [Describe selection]; 4. read the [Caption] panel. --auto captions the first image.
- Screenshot: `demos/screenshots/1815_blip_gallery.png`
- Real run: passed 1/1 assertions

### _1816_BLIP_Diag - Service health check

- Design file: `demos/pascal/_1816_BLIP_Diag/CapBLPDiag.lfm`; code `CapBLPDiag.pas` (class `TBLPDiag`); boot `_1816_BLIP_Diag.lpr`.
- Title: `BLIP Paperlight · 服务体检 / Diag`
- Purpose: One-click check of service info, protocol, default model, model list, readiness and a live caption probe.
- Click path: 1. runs by itself when opened; 2. [Re-check] runs it again; 3. read every [PASS]/[FAIL] row on the left and the log on the right. --auto prints the whole report.
- Screenshot: `demos/screenshots/1816_blip_diag.png`
- Real run: passed 9/9 assertions

### _1817_BLIP_WordBoard - Caption word board

- Design file: `demos/pascal/_1817_BLIP_WordBoard/CapBLPWordBoard.lfm`; code `CapBLPWordBoard.pas` (class `TBLPWordBoard`); boot `_1817_BLIP_WordBoard.lpr`.
- Title: `BLIP Paperlight · 描述词板 / WordBoard`
- Purpose: Split every caption into words (English words / Chinese character pairs), count frequencies and build a reusable word board.
- Click path: 1. pick folder and model; 2. click [Build word board]; 3. left captions, middle top words and share, right log; saved as _wordboard.txt. --auto builds it.
- Screenshot: `demos/screenshots/1817_blip_wordboard.png`
- Real run: passed 2/2 assertions

### _1818_BLIP_CaptionCards - Shareable caption card

- Design file: `demos/pascal/_1818_BLIP_CaptionCards/CapBLPCaptionCards.lfm`; code `CapBLPCaptionCards.pas` (class `TBLPCaptionCards`); boot `_1818_BLIP_CaptionCards.lpr`.
- Title: `BLIP Paperlight · 图文卡片 / CaptionCards`
- Purpose: Wrap one caption into a shareable Markdown card (repo, model, task, ms and a quote-style sentence).
- Click path: 1. pick image and model; 2. click [Build card]; 3. preview the card in the middle; [Save card .md] saves again; the card is saved as _card.md. --auto builds and saves.
- Screenshot: `demos/screenshots/1818_blip_captioncards.png`
- Real run: passed 1/1 assertions

## Visual review

Every screenshot in `demos/screenshots/` was opened and inspected after the `--auto` run: header gradient and purpose text render inside the gradient band, no clipped button captions, no overlapping controls, the working area shows real captions/timings from the local service and the theme colours match the family.

## Known limits

- The long description column of Compare/Batch grids clips very long sentences at the column edge; the full sentence is always in `<exe>_result.json`.
- Windows only (LCL with `Win32WidgetSet`); 96 DPI layout, no HiDPI scaling claims.
