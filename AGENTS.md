# How To Use Authentication Kit

HarmonyOS smart watch codelab for user identity authentication with the system authentication widget. One `Swiper` holds four tap targets ("Authentication Guide Example 1" to "4"); each builds a 16-byte random challenge with Crypto Architecture Kit, creates a `userAuth.UserAuthInstance` with a `WidgetParam` title, subscribes to `result` and calls `start()`. Example 1 asks for PIN or face, examples 2 and 3 reuse a recent unlock result (`AUTH_TYPE_RELEVANT`, `CALLER_IRRELEVANT_AUTH_TYPE_RELEVANT`), example 4 passes the UI context to the widget. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 5.0.4(16), compatible (`build-profile.json5`; no `targetSdkVersion`); hvigor model 5.1.0 |
| Kits | User Authentication Kit (`@kit.UserAuthenticationKit` `userAuth`), Crypto Architecture Kit (`cryptoFramework.createRandom`), Basic Services Kit |
| Permissions | `ohos.permission.ACCESS_BIOMETRIC` (`usedScene.abilities` lists `FormAbility`, which does not exist in this module) |
| Bundle | `com.hmosdemos.wearable.how_to_use_authentication_kit` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | The four authentication examples as `Swiper` pages, each started by tapping its text |
| `entry/src/main/ets/entryability/EntryAbility.ets` | Loads `pages/Index` |
| `entry/src/main/module.json5` | Device type and the biometric permission |

## Before it runs

- The watch needs a lock screen PIN set; otherwise `getUserAuthInstance`/`start` fails and the widget does not appear.
- Results are not shown: every `onResult` callback and `catch` block is empty. Add logging (`hilog`) or UI state to see `result.result` and the token.
- `aboutToAppear` calls `getAvailableStatus(PIN, ATL3)` and ignores the outcome; the top-level `challenge`, `authType` and `authTrustLevel` constants are unused.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a physical watch (the authentication widget needs a real lock screen credential). Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- Use a fresh random challenge per authentication; unsubscribe with `off('result')` when done.
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
