# Platform Compatibility

Verified for zCaption-BLIP (single-backend repository split from zCaption-LF on 2026-12-26):

- **Operating system**: Windows x64 (Windows 10/11 family; PowerShell 7 and Windows PowerShell 5.1 for the helper scripts).
- **Control process**: Python 3.10+ standard-library runtime (host Python 3.13 used in verification).
- **Worker environment**: The shared Florence/BLIP worker environment `envs/florence` (Python 3.11 + PyTorch CPU), pinned in `requirements/worker-blip-py311.txt`, adapter `src/captionlf/workers/blip.py`.
- **Models**: blip-base (caption); blip-large (caption).
- **Pascal**: FPC 3.2.2 x86-64 through Lazarus `lazbuild`; 9 demo programs built (1 console CLI + 8 LCL windows, each window defined by a paired `.lfm` design file), plus the 6-unit Pascal client in `clients/pascal/`.
- **Verified run**: 9/9 demo programs passed on Windows x64 CPU with real photos through the LingoFuse service; raw results, run logs and screenshots are in `source-data/demo/` and `demos/screenshots/`.
- **Runtime DLLs**: LingoFuse 64-bit Windows runtime as a matched four-DLL set, placed by `scripts/fetch_runtime.ps1` (never committed).
- **Protocol**: LingoFuse protocol v1 JSON envelope, App `Caption`, endpoint `ipc:caption`; methods `caption.info / caption.health / caption.list_models / caption.caption / caption.ping / caption.bye / caption.shutdown`.

Not verified (honest gaps):

- GPU (CUDA) inference. `service.json` entries accept `device: "cuda"` and `dtype: "float16"`, but no CUDA machine was used for the release evidence. CPU is the only claimed configuration.
- Linux or macOS. The Python library code is largely portable, but LingoFuse DLL loading, `scripts/*.ps1`, `Binary/*.dll` placement and the Pascal demos target Windows only.
- Delphi compilation of the client units (FPC only was checked).
- Multi-image batch calls; the API captions one image per request.
- Training or fine-tuning of the caption model.
- Tasks other than `caption` (the BLIP adapter supports `caption` inference only).

Test matrix (one line per demo program, measured on this machine):

- `_1810_BLIP_CLI` - pass (1/1 checks, 15.0 s)
- `_1811_BLIP_Studio` - pass (1/1 checks, 19.0 s, 1 screenshot(s))
- `_1812_BLIP_FastSnap` - pass (2/2 checks, 15.0 s, 1 screenshot(s))
- `_1813_BLIP_Batch` - pass (2/2 checks, 15.0 s, 1 screenshot(s))
- `_1814_BLIP_Compare` - pass (2/2 checks, 33.0 s, 1 screenshot(s))
- `_1815_BLIP_Gallery` - pass (1/1 checks, 13.0 s, 1 screenshot(s))
- `_1816_BLIP_Diag` - pass (9/9 checks, 12.0 s, 1 screenshot(s))
- `_1817_BLIP_WordBoard` - pass (2/2 checks, 16.0 s, 1 screenshot(s))
- `_1818_BLIP_CaptionCards` - pass (1/1 checks, 13.0 s, 1 screenshot(s))
