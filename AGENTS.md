# Picture-Guesser-Master

Smart watch game screens for guessing a picture from a partly covered, shuffled puzzle grid: menu, puzzle, answer input, result, help and high scores, with score and lives in `AppStorage`. Several links between the screens are not wired yet, see "State of the game flow". Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Navigation` with a route map |
| SDK | HarmonyOS 5.1.0(18) compatible; no target set (`build-profile.json5`) |
| Kits | ArkUI (`ArcList`, `ArcButton`), ArkData (`preferences`) |
| Permissions | `ohos.permission.INTERNET` (no code uses the network) |
| Tested on | Huawei Watch 5 |

## Layout

Sources are under `entry/src/main/ets/`.

| Path | Role |
|---|---|
| `pages/Index.ets` | Menu; hosts `Navigation`, creates the `AppStorage` keys `lives`, `imageId`, `userGuess`, `score` |
| `viewModel/MainMenuItems.ets` | Menu entries and their route names |
| `pages/GamePage.ets` | Random picture and puzzle grid |
| `pages/InputPage.ets` | Answer input |
| `pages/GuessPage.ets` | Checks the answer, updates score and lives |
| `pages/ResultPage.ets` | Second result screen; nothing opens it |
| `pages/ScorePage.ets` | Top five scores in the `GameScores` preferences file |
| `pages/HelpPage.ets` | Rules |
| `common/GameTypes.ets` | `GameImage`, `JigsawPiece`, the picture database and `generateJigsawPieces` |
| `utils/` | `RandomGenerator` (linear congruential), `Logger`, unused `PreferencesUtil` |
| `entry/src/main/resources/base/profile/route_map.json` | Page routes |

## Game rules in code

- Difficulty 1, 2 or 3 gives a 2x2, 3x3 or 4x4 grid. Each piece is visible with probability `1 - 0.3 * difficulty`; at least one always is. Pieces are shuffled.
- Right answer: `difficulty * 10` points. Wrong answer: minus 5 points (not below 0) and one life. The comparison ignores case.
- To add a picture, put it in `base/media` and add an entry with a unique `id` to `getImageDatabase`.

## State of the game flow

| Gap | Where |
|---|---|
| Sub-pages create their own `NavPathStack` and never take the real one from `NavDestination.onReady`, so "Make a Guess", "Submit" and "Back to Menu" have no effect on the visible navigation | All pages except `Index.ets` |
| The chosen picture's id is never written to `imageId` | `GamePage.ets` |
| The typed text is never written to `userGuess` | `InputPage.ets` |
| `addNewScore` is never called, so high scores stay at 0 | `ScorePage.ets` |
| `Index` is pushed as a route but is not in `route_map.json` | `GuessPage.ets`, `ResultPage.ets` |

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Register new pages in `route_map.json` with an exported `@Builder`.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
