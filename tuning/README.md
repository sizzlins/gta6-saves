# Lenovo LOQ 15IRX9 (`83DV`) — GTA VI Tuning Snapshot

Hardware: **i7-13650HX** · **RTX 4060 Laptop 8 GB** · **1×16 GB DDR5-4800** · **512 GB Kioxia NVMe**

## Tuned vs Normal (Stock)

| Setting | Normal (Stock) | Tuned (`tuned/`) |
|---|---|---|
| **LLT Power Mode** | `Balance` (or `Default` preset: 60/119 W, 56 s, 97 °C) | `Custom` (`GTA 6`: **PL1 70 W / PL2 85 W / Tau 28 s / Cross-Load 55 W / 93 °C**) |
| **LLT GPU TGP** | Default (`60 W` + `20 W` boost) | **`105 W` cTGP + `25 W` Dynamic Boost**, `87 °C` cap |
| **LLT GPU Overclock** | Off (`+0 / +0 MHz`) | **On (`+75 MHz` core / `+200 MHz` VRAM)** |
| **ThrottleStop FIVR** | Profile 2 (`Game`): **`0 mV` stock** | Profile 1 (`Performance`): **Core `-140.6 mV`**, **P-Cache `-100.6 mV`**, **V/F Pt1 `+150.4 mV`** |
| **VODKA (`v0.8.0`)** | Series S, DLSS Quality + 2× FG, DRED off, `streamBudget: null` (Auto) | Same (`vodka-launcher-config.json`, `vodka-settings.ini`) |

## Saved Files
- `tuned/godmode.json` → `%LOCALAPPDATA%\LenovoLegionToolkit\godmode.json`
- `tuned/gpu_oc.json` → `%LOCALAPPDATA%\LenovoLegionToolkit\gpu_oc.json`
- `tuned/ThrottleStop.ini` → `C:\Users\LOQ\Downloads\ThrottleStop\ThrottleStop.ini`
- `tuned/vodka-launcher-config.json` → `C:\Games\Vodka\launcher-config.json`
- `tuned/vodka-settings.ini` → `C:\Games\Vodka\data\7952987A\settings.ini`
- `baseline/` → Pre-tuning LLT `godmode.json` and `gpu_oc.json` backups

## Quick A/B Toggle (No File Copy Needed)
- **Go Normal:** LLT → **Power Mode: `Balance`** + **Overclock GPU: `OFF`** · ThrottleStop → click **2nd dot (`Game`)** (`0 mV` stock)
- **Go Tuned:** LLT → **Power Mode: `Custom` (`GTA 6`)** + **Overclock GPU: `ON`** · ThrottleStop → click **1st dot (`Performance`)** (`-140.6 / -100.6 mV`)
