# zCaption-BLIP - Models

Weights are never committed. `download_models.py` fetches every file from the dedicated ModelScope repositories listed below and verifies size and SHA-256 against `config/models.json`.

## Summary

- 2 model(s), 16 files, 2,870,735,476 bytes (2.67 GiB) in total.
- Default model: `blip-base` (preloaded by the service).
- Output language: English.
- Task support: `caption` only.
- Worker environment: `envs/florence` (Python 3.11, PyTorch CPU).

## Model list

### blip-base

- Title: BLIP image captioning base (Salesforce, PyTorch)
- License: BSD-3-Clause
- ModelScope repository: `PassByYou888/blip-image-captioning-base`
- Upstream: Salesforce/blip-image-captioning-base
- Destination: `${CAPTION_LAB_ROOT}/models/blip-image-captioning-base` (8 files, 990,770,716 bytes)
- Primary weight: `pytorch_model.bin` (989,820,849 bytes, SHA-256 `d6638651a5526cc2ede56f2b5104d6851b0755816d220e5e046870430180c767`)
- Tasks: caption; languages: en; max_new_tokens: 40
- Aliases: blip
- Notes: Classic English one-sentence captioner; 0.22B params; fastest on CPU

### blip-large

- Title: BLIP image captioning large (Salesforce, PyTorch)
- License: BSD-3-Clause
- ModelScope repository: `PassByYou888/blip-image-captioning-large`
- Upstream: Salesforce/blip-image-captioning-large
- Destination: `${CAPTION_LAB_ROOT}/models/blip-image-captioning-large` (8 files, 1,879,964,760 bytes)
- Primary weight: `model.safetensors` (1,879,014,680 bytes, SHA-256 `ebc867586b8318647dd7b75ef8e52f93f89b98ac7dcbd04d10219d33b9a68c6f`)
- Tasks: caption; languages: en; max_new_tokens: 40
- Aliases: blip-large-en
- Notes: Larger BLIP captioner; 0.47B params

## File inventory

### blip-base files

- `config.json` - 4,563 bytes
- `preprocessor_config.json` - 287 bytes
- `special_tokens_map.json` - 125 bytes
- `tokenizer.json` - 711,396 bytes
- `tokenizer_config.json` - 506 bytes
- `vocab.txt` - 231,508 bytes
- `pytorch_model.bin` - 989,820,849 bytes (weight)
- `LICENSE.txt` - 1,482 bytes

### blip-large files

- `config.json` - 4,597 bytes
- `preprocessor_config.json` - 445 bytes
- `special_tokens_map.json` - 125 bytes
- `tokenizer.json` - 711,396 bytes
- `tokenizer_config.json` - 527 bytes
- `vocab.txt` - 231,508 bytes
- `model.safetensors` - 1,879,014,680 bytes (weight)
- `LICENSE.txt` - 1,482 bytes

## Licences

- **BLIP**: BSD-3-Clause (Salesforce.com, Inc.), full text in `LICENSES/BLIP-BSD-3-Clause.txt`.

The full texts are in `LICENSES/`; see also `THIRD_PARTY_NOTICES.md`.
