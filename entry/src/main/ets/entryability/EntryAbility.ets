// entry/src/main/ets/entryability/EntryAbility.ts
import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';

export default class EntryAbility extends UIAbility {
  onWindowStageCreate(windowStage: window.WindowStage): void {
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