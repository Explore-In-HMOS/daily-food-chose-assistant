# Daily Food Chose Assistant

Smart wearable (HarmonyOS watch) app that picks a restaurant for you. After an animated splash screen it gets the current location (falling back to a fixed point in Izmir when location is denied or fails), runs a Map Kit Site nearby search for restaurants within 1.5 km, shows the city and one suggestion ("How about trying X ...?"). Accept stores the choice in preferences; Try Another runs the search again. Enter and Tab key events (watch buttons) do the same with vibration. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model; `SplashPage` hosts a `Navigation`, `HomePage` is a `NavDestination` (`@ComponentV2`, `@ObservedV2` view model) |
| SDK | HarmonyOS 5.1.0(18), target and compatible (`build-profile.json5`) |
| Kits | Map Kit (`site.nearbySearch`), Location Kit (`geoLocationManager.getCurrentLocation`), Background Tasks Kit (`reminderAgentManager`), `@ohos.resourceschedule.workScheduler`, Notification Kit, ArkData (`preferences`), Input Kit (`KeyCode`), Sensor Service Kit (`vibrator`) |
| Permissions | `ohos.permission.INTERNET`, `ohos.permission.ACCELEROMETER` (no code uses it), `ohos.permission.VIBRATE`, `ohos.permission.LOCATION`, `ohos.permission.APPROXIMATELY_LOCATION` (both with `usedScene.abilities: ["MainAbility"]`; the ability is `EntryAbility`) |
| Bundle | `com.hmosdemos.wearable.dailyfoodchoseassistant` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/SplashPage.ets` | Start page (`loadContent('pages/SplashPage')`), timed animations, then `pushPathByName('HomePage')` |
| `entry/src/main/ets/pages/HomePage.ets` | Suggestion screen, Accept/Try buttons, key handling, vibration; asks for notification and location permission |
| `entry/src/main/ets/viewmodel/IndexViewModel.ets` | Location, city lookup, restaurant list (8 hard-coded defaults), `generateRecommendation` (`Date.now()` modulo list length) |
| `entry/src/main/ets/utils/MapUtils.ets` | Site Kit nearby search (`poiTypes: ['restaurant']`, radius 1500 m, 20 results) and `Site` to `Restaurant` mapping |
| `entry/src/main/ets/utils/LocationUtils.ets` | `LocationService`: permission check, current location with fallback |
| `entry/src/main/ets/utils/PermissionManager.ets` | Generic permission check and request |
| `entry/src/main/ets/utils/BackgroundTaskUtils.ets` | Publishes a 5 s timer reminder titled "Mood Logger" on every `HomePage` appear; `cancelAll` via `workScheduler` |
| `entry/src/main/ets/utils/NotificationManager.ets`, `PreferencesUtils.ets`, `Logger.ets` | Helpers (`myStore` preferences file, key `selection`) |
| `entry/src/main/resources/base/profile/route_map.json` | `HomePage` route |

## Before it runs

- Map Kit needs the app registered in AppGallery Connect with Map Kit enabled, the bundle name `com.hmosdemos.wearable.dailyfoodchoseassistant` (or yours) matching AGC, the signing certificate fingerprint added there, and the `client_id` metadata in `module.json5`; the repo has none of these, so the nearby search fails and the default list is used.
- The reminder in `BackgroundTaskUtils` needs `ohos.permission.PUBLISH_AGENT_REMINDER`, which `module.json5` does not declare.
- Location needs a device with location services on; the emulator returns the fallback point.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later.
2. Signing: `signingConfigs` in `build-profile.json5` is empty. Map Kit needs a manual signature whose fingerprint is registered in AGC; automatic signing is enough for the UI.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- Declare in `module.json5` every permission the code requests, and only those; `usedScene.abilities` must name real abilities.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`) or `agconnect-services.json` with real IDs.
- License: MIT, `Copyright (c) 2025 Explore-In-HMOS`.
