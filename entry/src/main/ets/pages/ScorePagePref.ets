// entry/src/main/ets/pages/ScorePage.ets
import router from '@ohos.router';

@Entry
@Component
export struct ScorePage {
  @State highScores: number[] = [150, 120, 100, 80, 60]; // Sample scores

  build() {
    Column() {
      Text('High Scores')
        .fontSize(16)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 15 })

      // Scores list
      List({ space: 5 }) {
        ForEach(this.highScores, (score: number, index: number) => {
          ListItem() {
            Row() {
              Text(`${index + 1}.`)
                .fontSize(14)
                .fontColor('#FFD700')
                .width(30)

              Text(score.toString())
                .fontSize(14)
                .fontColor('#FFFFFF')
                .layoutWeight(1)

              Text('points')
                .fontSize(12)
                .fontColor('#CCCCCC')
            }
            .width('100%')
            .padding(8)
            .backgroundColor(index === 0 ? '#2a2a2a' : '#1a1a1a')
            .borderRadius(5)
          }
        })
      }
      .width('90%')
      .layoutWeight(1)

      // Action buttons
      Button('Back to Menu')
        .width(120)
        .height(35)
        .backgroundColor('#6c757d')
        .fontColor('#FFFFFF')
        .fontSize(12)
        .margin({ bottom: 20 })
        .onClick(() => {
          router.back();
        })

      Button('Reset Scores')
        .width(120)
        .height(35)
        .backgroundColor('#dc3545')
        .fontColor('#FFFFFF')
        .fontSize(12)
        .margin({ bottom: 20 })
        .onClick(() => {
          this.resetScores();
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#1a1a1a')
    .alignItems(HorizontalAlign.Center)
  }

  private resetScores(): void {
    this.highScores = [0, 0, 0, 0, 0];
  }
}