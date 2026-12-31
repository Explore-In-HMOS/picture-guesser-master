> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/picture-guesser-master/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# Picture-Guesser-Master

This is a simple picture guessing game application demonstrating jigsaw puzzle gameplay capabilities. 
The app provides image puzzle presentation and guessing mechanics and score tracking features.

# Preview

<p align="left">
  <img src="./screenshots/44.gif" width="24%">
  <img src="./screenshots/1.png" width="24%">
  <img src="./screenshots/2.png" width="24%">
  <img src="./screenshots/3.png" width="24%">
</p>

# Use Cases

- Jigsaw puzzle image presentation
- Picture guessing gameplay
- Score tracking and high scores

# Tech Stack

- **Languages**: ArkTS, Typescript
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Vers 5.1.0.842
- **Libraries**: @kit.ArkWeb, @kit.ArkUI

# Directory Structure

```
entry/src/main/ets/
|---common
| |---GameTypes.ets # Game data structures and logic
|---entryability
| |---EntryAbility.ets # Application entry point
|---pages
| |---GamePage.ets # Jigsaw puzzle gameplay screen
| |---GuessPage.ets # Answer input screen
| |---ResultPage.ets # Results display screen
| |---ScorePage.ets # High scores screen
| |---HelpPage.ets # Game instructions
| |---Index.ets # Main menu screen
|---components
| |---BlurRevealImage.ets # Image display components
```

# Constraints and Restrictions
## Supported Devices
- Huawei Watch 5

# LICENSE

Picture Guess Master is distributed under the terms of the MIT License.
See the [LICENSE](/LICENSE) for more information.