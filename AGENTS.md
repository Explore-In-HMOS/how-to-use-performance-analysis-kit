# How To Use Performance Analysis Kit

HarmonyOS smart watch codelab that reads the app's own runtime figures with Performance Analysis Kit and shows them as swipeable cards: native heap size, allocated and free native heap, PSS, process CPU usage, ArkTS VM heap (`getAppVMMemoryInfo`) and system memory (`getSystemMemInfo`). It also adds a HiChecker rule (`RULE_THREAD_CHECK_SLOW_PROCESS`) on page load. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page with a `Swiper` |
| SDK | HarmonyOS 5.1.0(18), compatible (`build-profile.json5`; no `targetSdkVersion`) |
| Kits | Performance Analysis Kit (`hichecker`, `hidebug`), Basic Services Kit (`BusinessError`) |
| Permissions | None |
| Third-party packages | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | All API calls (`hidebug.*`, `hichecker.*`) and the `Swiper` of seven text cards |
| `entry/src/main/module.json5` | Module config, wearable only |
| `entry/src/test/`, `entry/src/ohosTest/` | Template unit and instrumentation tests |
| `screenshots/` | README previews |

## API notes

| Call | Unit / meaning |
|---|---|
| `hidebug.getNativeHeapSize`, `getNativeHeapAllocatedSize`, `getNativeHeapFreeSize` | bytes, `bigint` |
| `hidebug.getPss` | KB, `bigint` (the card labels it "bigint", not KB) |
| `hidebug.getCpuUsage` | CPU usage of this process, not the whole device |
| `hidebug.getAppVMMemoryInfo` | `totalHeap`, `heapUsed`, `allArraySize` |
| `hidebug.getSystemMemInfo` | `totalMem`, `freeMem`, `availableMem` |

- Values are read once inside `build()`; nothing refreshes them. Add a timer and `@State` if live values are needed.
- `addCheckRule()` and `removeCheckRule()` are defined but never called; `containsCheckRule()` discards its results.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later (README: 5.1.0.828 SP1).
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) 2025 Explore-In-HMOS`.
