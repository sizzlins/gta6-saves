# Lenovo LOQ 15IRX9 (`83DV`) GTA VI tuning

Laptop specs: i7-13650HX, RTX 4060 Laptop (8 GB), 1x16 GB DDR5-4800, 512 GB Kioxia NVMe. Running GTA VI (Series S profile) on VODKA.

## TL;DR

- Average FPS stayed basically the same (~29-30 real FPS / 58-59 FPS with DLSS 2x FG at 1080p Quality). The RTX 4060 sits at 91-92% load either way, so CPU tuning will not raise average FPS here.
- Lows and hitching got better (1% low 9 -> 11 FPS, 0.1% low 2 -> 7 FPS, worst 60s spike 1020.9 ms -> 134.3 ms), and CPU temps dropped out of the 96-100 °C spike range.
- I skipped UXTU because this is an Intel HX chip (no AMD Curve Optimizer, and it fights Lenovo Legion Toolkit). Everything here is Lenovo Legion Toolkit + ThrottleStop + VODKA settings.
- If you want more average FPS on an RTX 4060 Laptop, drop DLSS from Quality to Balanced (`F10` in VODKA).

## Same-scene A/B benchmark (Dec 19, 2026)

Same spot, same VODKA settings (Series S, 1280x720 -> 1920x1080 DLSS Quality, DLSS 2x FG, `streamBudget: null` Auto).

| Metric | Stock (`20:09:20`) | Tuned (`20:11:00`) | Diff |
|---|---|---|---|
| Displayed FPS (DLSS 2x) | 59 FPS | 58 FPS | ~same |
| Real FPS / frame time | 30 FPS (33.8 ms) | 29 FPS (34.8 ms) | ~same |
| 1% low | 9 FPS | 11 FPS | +22% |
| 0.1% low | 2 FPS | 7 FPS | 3.5x |
| Worst hitch (last 60s) | 1020.9 ms | 134.3 ms | 7.6x shorter |
| GPU / CPU / Whole PC | 91% / 83% / 100% | 92% / 81% / 97% | slightly less CPU pressure |
| VRAM / Shared mem | 6.5 / 6.8 GB (1.0 GB shared) | 6.5 / 6.7 GB (0.9 GB shared) | same |

Caveat on that `1020.9 ms` stock spike: if the screenshot was taken within 60 seconds of loading the save or Alt-Tabbing back in, part of that worst spike can come from the load/Alt-Tab rather than normal gameplay.

### Stock (`20:09:20`)

![Stock A/B screenshot](benchmarks/stock-20-09-20.png)

### Tuned (`20:11:00`)

![Tuned A/B screenshot](benchmarks/tuned-20-11-00.png)

## Footprint and 2-hour stability run

Live GPU footprint (`nvidia-smi`, tuned profile in-game):
- 2625 MHz core / 8001 MHz VRAM at 58.5 W and 76.6-78.6 °C.
- `SW Power Cap: Not Active`, `HW Thermal Slowdown: Not Active`.

VRAM telemetry (`vram-observed.json`, `streamBudget: null` Auto):
- DLSS Quality (10,159 samples): 6,532 MB median, 6,789 MB peak vs 7,087 MB Windows DXGI budget. Zero VRAM pressure events (`overTargetSamples: 0 / 10,159`). The ~1.0 GB shown in Shared memory is normal D3D12 upload/staging memory, not VRAM overflow.
- DLSS Balanced + textures `1 level down` (254,869 samples over ~2 hours): 5,953 MB median, 6,792 MB peak vs 7,139 MB budget, zero pressure events (~1 GB headroom).

2-hour play session (`launcher.log`, 116.7 min active on Dec 19-20):
- 29.6 median real FPS (~59 FG FPS), 8.4 ms median CPU prep, 49.2 ms median 99th-percentile frame time.
- 0 crashes, 0 WHEA errors, 0 `nvlddmkm` driver resets. (Earlier `+150 / +400 MHz` GPU OC did trigger `nvlddmkm` Event ID 153; backing off to `+75 / +200 MHz` fixed it.)
- Remaining hitches (1,788 frames >= 65 ms, median 71.2 ms) came from CPU prep (22.1 ms median) and `thin_wait_ms` (16.4 ms median) plus tight 16 GB single-channel system RAM (20.2 GB committed, 3.2 GB free). Turning `lazyPipelines` off cut shader/PSO stalls to near zero (`making > 0` twice in 2 hours).

## Exact settings (Stock vs Tuned)

| Tool / Setting | Stock | Tuned (`tuned/`) |
|---|---|---|
| LLT Power Mode | `Balance` (default preset: 60/119 W, 56 s, 97 °C) | `Custom` (`GTA 6`: PL1 70 W, PL2 85 W, Tau 28 s, Cross-Load 55 W, 93 °C cap) |
| LLT GPU TGP | Default (60 W + 20 W boost) | 105 W cTGP + 25 W Dynamic Boost, 87 °C cap |
| LLT GPU Overclock | Off (+0 / +0 MHz) | On (+75 MHz core / +200 MHz VRAM) |
| ThrottleStop FIVR | Profile 2 (`Game`): 0 mV | Profile 1 (`Performance`): Core -140.6 mV, P-Cache -100.6 mV, E-Cache -100.6 mV, V/F Pt1 +150.4 mV |
| VODKA | Series S, DLSS Quality + 2x FG, `streamBudget: null` (Auto) | Same, plus `lazyPipelines: false`, DRED off, `subrenderWorkers: 8`, `texture_detail = 1 level down` |

Do not copy `-140.6 mV` straight onto another i7-13650HX. Every chip bins differently. Start around `-80` or `-100 mV` on Core and P-Cache, run TS Bench (both 20-thread 960M and 2-thread 120M) and check Windows Event Viewer for WHEA errors after each 10 mV step. Keep V/F Point 1 bumped if idle/light-load crashes show up.

## Quick A/B switch (no file copying)

- Stock: LLT -> Power Mode `Balance`, GPU Overclock `OFF`. ThrottleStop -> 2nd dot (`Game`, 0 mV).
- Tuned: LLT -> Power Mode `Custom` (`GTA 6`), GPU Overclock `ON`. ThrottleStop -> 1st dot (`Performance`, -140.6 mV Core / -100.6 mV P- & E-Cache).

## Files in this folder

- `tuned/godmode.json` -> `%LOCALAPPDATA%\LenovoLegionToolkit\godmode.json`
- `tuned/gpu_oc.json` -> `%LOCALAPPDATA%\LenovoLegionToolkit\gpu_oc.json`
- `tuned/ThrottleStop.ini` -> `C:\Users\LOQ\Downloads\ThrottleStop\ThrottleStop.ini`
- `tuned/vodka-launcher-config.json` -> `C:\Games\Vodka\launcher-config.json`
- `tuned/vodka-settings.ini` -> `C:\Games\Vodka\data\7952987A\settings.ini`
- `baseline/` -> pre-tuning LLT `godmode.json` and `gpu_oc.json` backups
- `benchmarks/` -> the two A/B screenshots shown above
