# zCaption-BLIP - Demos

Nine Pascal demos ship with this repository: one console CLI and eight Lazarus/FPC LCL windows. Every window is defined by a real `.lfm` design file paired with a `.pas` unit (`{$R *.lfm}`), body text is at least 12 pt (`Font.Height=-16`) and the header states purpose and click path. All numbers below come from the archived real run in `source-data/demo/suite_evidence.json`.

## Common switches of the GUI demos

- `--auto` - run the built-in scenario without clicking, then close.
- `--image=<path>` - image used by the scenario (default `demos/assets/park_dog.jpg` found from the exe folder).
- `--shot=<png path>` - where the demo saves its own client-area screenshot.
- `--endpoint=<name>` - LingoFuse endpoint (default `ipc:caption`).

Every GUI demo writes `<exe name>_result.json` and `<exe name>_run.log` next to the executable.

## Demo list

### _1810_BLIP_CLI - CLI

Console tool. Reads one image, calls the local service through the Pascal client, prints the caption and timings, writes `_1810_BLIP_CLI_result.json` and `_1810_BLIP_CLI_run.log`.

Options: `--image=<path>` `--model=<id>` `--task=caption` `--info` `--base=<repo root>` `--endpoint=ipc:caption` `--no-start` `--json=<file>` `--log=<file>`. Exit code 0 on success, 1 on caption failure, 2 on bad arguments, 3 when the service is not reachable.

Example: `demos\pascal\Binary\_1810_BLIP_CLI.exe --image=demos\assets\park_dog.jpg --model=blip-base`

- Real run: model `blip-base`, task `caption`, caption `a woman walking two dogs in a field`, inference 2.77 s

### _1811_BLIP_Studio - Single-image caption workbench

Purpose: Turn one photo into one plain sentence with the local caption model (no LLM).

Click path: 1. [Browse image...] or keep the sample photo; 2. pick the model in [Model] (all models of this repository run the single caption task); 3. click [Describe]; 4. read caption, timings and model info on the right. --auto describes once and writes _result.json + screenshot.

Design file: `CapBLPStudio.lfm` / `CapBLPStudio.pas` (class `TBLPStudio`), project `_1811_BLIP_Studio.lpr`.

- Real run: passed 1/1; screenshot `demos/screenshots/1811_blip_studio.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (3.25 s)

### _1812_BLIP_FastSnap - Fast snap streak

Purpose: Shows the instant "photo in, sentence out" feel in large type; step photo by photo or snap them all.

Click path: 1. images load from the folder; 2. click [Next] or [Snap all]; 3. read the big caption on the right and the per-image log below. --auto snaps everything.

Design file: `CapBLPFastSnap.lfm` / `CapBLPFastSnap.pas` (class `TBLPFastSnap`), project `_1812_BLIP_FastSnap.lpr`.

- Real run: passed 2/2; screenshot `demos/screenshots/1812_blip_fastsnap.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.57 s)
  - `blip-base` / `caption`: `a person walking a small dog on a leash` (2.60 s)

### _1813_BLIP_Batch - Batch describe queue

Purpose: Caption every image of a folder and collect the sentences in one grid.

Click path: 1. [Browse folder...] to choose a folder (default demos\assets); 2. pick model; 3. click [Describe all]; 4. read caption / ms / status per row, log on the right. --auto runs the whole folder.

Design file: `CapBLPBatch.lfm` / `CapBLPBatch.pas` (class `TBLPBatch`), project `_1813_BLIP_Batch.lpr`.

- Real run: passed 2/2; screenshot `demos/screenshots/1813_blip_batch.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.47 s)
  - `blip-base` / `caption`: `a person walking a small dog on a leash` (2.73 s)

### _1814_BLIP_Compare - Same-image model comparison

Purpose: Send one photo to every model of this repository (one caption run per model) and compare.

Click path: 1. keep or pick the comparison photo; 2. click [Run all comparisons]; 3. read model / task / ms / caption per row. --auto runs every combination.

Design file: `CapBLPCompare.lfm` / `CapBLPCompare.pas` (class `TBLPCompare`), project `_1814_BLIP_Compare.lpr`.

- Real run: passed 2/2; screenshot `demos/screenshots/1814_blip_compare.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.81 s)
  - `blip-large` / `caption`: `there is a woman walking two dogs on a leash in the woods` (5.67 s)

### _1815_BLIP_Gallery - Gallery browser

Purpose: Browse a folder as a small gallery and caption the photo you select.

Click path: 1. click an image in the left list; 2. preview it in the middle; 3. click [Describe selection]; 4. read the [Caption] panel. --auto captions the first image.

Design file: `CapBLPGallery.lfm` / `CapBLPGallery.pas` (class `TBLPGallery`), project `_1815_BLIP_Gallery.lpr`.

- Real run: passed 1/1; screenshot `demos/screenshots/1815_blip_gallery.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.66 s)

### _1816_BLIP_Diag - Service health check

Purpose: One-click check of service info, protocol, default model, model list, readiness and a live caption probe.

Click path: 1. runs by itself when opened; 2. [Re-check] runs it again; 3. read every [PASS]/[FAIL] row on the left and the log on the right. --auto prints the whole report.

Design file: `CapBLPDiag.lfm` / `CapBLPDiag.pas` (class `TBLPDiag`), project `_1816_BLIP_Diag.lpr`.

- Real run: passed 9/9; screenshot `demos/screenshots/1816_blip_diag.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.29 s)

### _1817_BLIP_WordBoard - Caption word board

Purpose: Split every caption into words (English words / Chinese character pairs), count frequencies and build a reusable word board.

Click path: 1. pick folder and model; 2. click [Build word board]; 3. left captions, middle top words and share, right log; saved as _wordboard.txt. --auto builds it.

Design file: `CapBLPWordBoard.lfm` / `CapBLPWordBoard.pas` (class `TBLPWordBoard`), project `_1817_BLIP_WordBoard.lpr`.

- Real run: passed 2/2; screenshot `demos/screenshots/1817_blip_wordboard.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.62 s)
  - `blip-base` / `caption`: `a person walking a small dog on a leash` (2.82 s)

### _1818_BLIP_CaptionCards - Shareable caption card

Purpose: Wrap one caption into a shareable Markdown card (repo, model, task, ms and a quote-style sentence).

Click path: 1. pick image and model; 2. click [Build card]; 3. preview the card in the middle; [Save card .md] saves again; the card is saved as _card.md. --auto builds and saves.

Design file: `CapBLPCaptionCards.lfm` / `CapBLPCaptionCards.pas` (class `TBLPCaptionCards`), project `_1818_BLIP_CaptionCards.lpr`.

- Real run: passed 1/1; screenshot `demos/screenshots/1818_blip_captioncards.png`
  - `blip-base` / `caption`: `a woman walking two dogs in a field` (2.52 s)

## Screenshots

Every window screenshot is a real client-area capture produced by the demo itself after real inference (`demos/screenshots/<demo number>_<repo>_<role>.png`). The CLI has no window and therefore no screenshot; its run log is archived as `source-data/demo/<cli>_run.log`.
Additional state captures use the same naming: `<name>_ready.png` is the window settled before the run (all eight GUI demos) and `<name>_small_dog.png` is a second run on `demos\assets\small_dog.jpg` (image demos only).

## Running the suite

```powershell
.\scripts\run_caption_demos.ps1 -LabRoot <prepared data root>
```

The runner kills stale `ipc:caption` python processes, starts this repository's service, runs the CLI and the eight windows with `--auto`, enforces a per-demo timeout with one retry, stops the service and writes `logs\demo_suite_summary.json`.
