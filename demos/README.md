# zCaption-BLIP demos

This folder holds the nine Pascal demos, two real test photos and the screenshots of a real run.

## Layout

- `pascal/_1810_BLIP_CLI/` - console demo (`_1810_BLIP_CLI.lpr`).
- `pascal/_NNNN_BLIP_<Role>/` - eight LCL windows, each `Cap*.lfm` + `Cap*.pas` + `.lpr`; see `LEDGER.md`.
- `pascal/common/` - shared demo core and theme unit; `pascal/zcore/` - bundled Z core units; `pascal/pmmake.pms` - build script.
- `assets/` - test photos; `screenshots/` - real captures written by the demos with `--shot`.

## Build

```powershell
.\scripts\build_pascal_demo.ps1
```

Runtime DLLs (`LingoFuse64.dll`, `z_ipc_64.dll`, `mimalloc64.dll`, `mimalloc-redirect.dll`) must sit in `pascal\Binary\` next to the executables; `scripts\fetch_runtime.ps1` copies them from a LingoFuse binary directory.

## Run

Set up a data root first (`docs/BUILD_AND_RUN.md`), then either start the service yourself (`scripts\start_service.ps1 -Background`) or let a demo start it (`Caption.Service.Manager` launches `caption_lf_service.py` when `ipc:caption` is not answering).

```powershell
.\demos\pascal\Binary\_1810_BLIP_CLI.exe --image=demos\assets\park_dog.jpg
.\demos\pascal\Binary\_1811_BLIP_Studio.exe --auto --image=demos\assets\park_dog.jpg --shot=demos\screenshots\1811_blip_studio.png
.\scripts\run_caption_demos.ps1 -LabRoot <prepared data root>
```

Only one zCaption family service can own `ipc:caption` at a time.

## Test photos

- `assets/park_dog.jpg` - Pexels photo 7210524 by Blue Bird, 1280x853, Pexels License.
- `assets/small_dog.jpg` - Pexels photo, Pexels License.

Both are real photographs; no AI-generated image is presented as a real scene.

## Screenshots

- `screenshots/1811_blip_studio.png` - Single-image caption workbench (_1811_BLIP_Studio)
- `screenshots/1812_blip_fastsnap.png` - Fast snap streak (_1812_BLIP_FastSnap)
- `screenshots/1813_blip_batch.png` - Batch describe queue (_1813_BLIP_Batch)
- `screenshots/1814_blip_compare.png` - Same-image model comparison (_1814_BLIP_Compare)
- `screenshots/1815_blip_gallery.png` - Gallery browser (_1815_BLIP_Gallery)
- `screenshots/1816_blip_diag.png` - Service health check (_1816_BLIP_Diag)
- `screenshots/1817_blip_wordboard.png` - Caption word board (_1817_BLIP_WordBoard)
- `screenshots/1818_blip_captioncards.png` - Shareable caption card (_1818_BLIP_CaptionCards)

Additional state captures sit next to each main screenshot: `<stem>_ready.png` is the window settled right after launch (service ready, before the run), and for image demos `<stem>_small_dog.png` is the same demo run on `demos\assets\small_dog.jpg`.
