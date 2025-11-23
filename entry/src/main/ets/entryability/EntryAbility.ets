// entry/src/main/ets/entryability/EntryAbility.ts
import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { AbilityConstant, Want } from '@kit.AbilityKit';

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onCreate');
  }

  onDestroy(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    globalThis.abilityContext = this.context;
    console.info('EntryAbility onWindowStageCreate');

    // For watch, use fullscreen
    windowStage.getMainWindow((err, mainWindow) => {
      if (err) {
        console.error('Failed to get main window');
        return;
      }
      mainWindow.setFullScreen(true);
    });

    windowStage.loadContent('pages/Index', (err) => {
      if (err) {
        console.error('Failed to load content', err);
      }
    });
  }
}