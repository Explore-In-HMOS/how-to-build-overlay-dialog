# How to Build Overlay Dialog

HarmonyOS smart watch codelab for static resource overlays. The `entry` module renders a brand card (name, slogan, accent colors) entirely from `$r('app.color.*')` and `$r('app.string.*')`; the `overlay_feature` shared module targets `entry` and redefines the same resource names with a second brand identity. Buttons on the page toggle the overlay with `overlay.setOverlayEnabled`, read its state with `getOverlayModuleInfo` on load, and list every overlay that targets `entry` with `getTargetOverlayModuleInfos`. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` in both modules |
| Language | ArkTS with ArkUI, Stage model, single page (`entry` `pages/Index`) |
| SDK | HarmonyOS 6.0.0(20), target and compatible (`build-profile.json5`); `modelVersion` 6.1.0 |
| Kits | Ability Kit (`overlay`), Basic Services Kit, ArkUI (`CircleShape`, `ShapeClip`) |
| Modules | `entry` (type `entry`), `overlay_feature` (type `shared`, `targetModuleName: "entry"`, `targetPriority: 1`) |
| Permissions | None |
| Third-party packages | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Brand card, overlay toggle, state query, target list |
| `entry/src/main/resources/base/element/color.json`, `string.json` | Base identity: `brand_primary`, `brand_accent`, `brand_bg`, `overlay_demo_color`, `brand_name`, `brand_slogan` plus non-overlaid UI colors |
| `overlay_feature/src/main/module.json5` | Overlay declaration (`targetModuleName`, `targetPriority`) |
| `overlay_feature/src/main/resources/base/element/color.json`, `string.json` | Second identity with the same resource names |
| `overlay_feature/src/main/ets/`, `overlay_feature/Index.ets` | Template leftovers from the HSP wizard (Hello World page, `add` helper); not used by the overlay |

## How the overlay works

- Only resources whose names exist in both modules are replaced. To make a new token overlay-able, add the same name to both `entry` and `overlay_feature` resources and reference it through `$r`.
- `setOverlayEnabled` changes the state at once, but resources are resolved at launch: the new colors and text show only after the app restarts.
- Static overlay modules may contain only resources; no `abilities`, `extensionAbilities` or `requestPermissions` in `overlay_feature/src/main/module.json5`, and no JSON images.
- `getOverlayModuleInfo` reports `state === 1` for enabled.

## Build and run

1. Open the repository root in DevEco Studio 6.0.0 or later.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` (builds `entry`; build `overlay_feature` as well, e.g. `hvigorw assembleHsp --mode module -p module=overlay_feature@default -p product=default`).
4. Deploy `overlay_feature` as its own run target in addition to `entry`: running `entry` alone did not reliably install or update the overlay on the test watch. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Keep every brand token in resources; never hard-code colors or text in the brand card.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
