> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-build-overlay-dialog/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How to Build Overlay Dialog

The `how-to-build-overlay-dialog` codelab demonstrates the HarmonyOS static overlay mechanism on a wearable: a base application ships one brand identity (name, slogan, and color palette) and a separate overlay module replaces those same resources with a second brand identity, without repackaging the base app—toggled at runtime with `setOverlayEnabled`, inspected with `getOverlayModuleInfo` and `getTargetOverlayModuleInfos`.

# Preview

<div>
  <img src="screenshots/1_out.png" width="24%" />
  <img src="screenshots/2_out.png" width="24%" />
  <img src="screenshots/3_out.png" width="24%" />
  <img src="screenshots/4_out.png" width="24%" />
</div>

# Use Cases

- **Runtime Overlay Toggling**: Enable or disable an overlay module from the running app with `overlay.setOverlayEnabled`, switching the entire brand identity as a single unit.
- **Overlay State Query**: Read the overlay module's current state, target module, and priority through `overlay.getOverlayModuleInfo` on page load to keep the UI in sync with reality.
- **Overlay Target Discovery**: List every overlay module that targets a given module using `overlay.getTargetOverlayModuleInfos`, surfacing name and enabled state.
- **Shared-Name Resource Override**: Define identical resource names (`brand_primary`, `brand_name`, `brand_slogan`, and more) in both the base module and the overlay module with different values, so the overlay substitutes colors and strings together.
- **Static Overlay Module Setup**: Mark a shared library (HSP) as an overlay module via the `targetModuleName` and `targetPriority` fields in `module.json5`, identifying it as an overlay at install time.
- **Resource-Driven UI**: Bind every visual token in the brand medallion to `$r('app.color.*')` and `$r('app.string.*')`, so the same layout renders two distinct identities without code changes.

# Tech Stack

- **Languages**: ArkTS / ArkUI
- **Frameworks**: HarmonyOS SDK 6.0.0(20)
- **Tools**: DevEco Studio, Hvigor
- **Libraries**:
    - `@kit.AbilityKit`
    - `@kit.BasicServicesKit`

# Directory Structure
```
entry/src/main/
|---ets/
|   |---entryability/
|   |   |---EntryAbility.ets
|   |---pages/
|       |---Index.ets
|---resources/
|   |---base/
|   |   |---element/
|   |   |   |---color.json
|   |   |   |---string.json
|---module.json5

overlay_feature/src/main/
|---resources/
|   |---base/
|   |   |---element/
|   |   |   |---color.json
|   |   |   |---string.json
|---module.json5
```

# Constraints and Restrictions

- **Overlay Module Deployment**: The overlay module (`overlay_feature`) must be deployed to the device as a separate run target in addition to running `entry`. Running `entry` alone did not reliably install or update the overlay package on the wearable used for testing.
- **Restart to Apply**: Toggling the overlay with `setOverlayEnabled` updates the overlay state immediately, but the visible colors and text change only after the app is restarted, because resources are resolved once when the app launches.
- **Static Mode Only**: This codelab uses static overlay mode. Overlay modules contain only resource files; `Ability`, `ExtensionAbility`, and `Permission` fields are not supported in an overlay module, and the overlay feature does not support JSON images.

## Supported Devices

- Huawei Watch 5

# License

`how-to-build-overlay-dialog` is distributed under the terms of the MIT License.
See the [LICENSE](LICENSE) for more information.