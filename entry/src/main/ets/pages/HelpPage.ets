// entry/src/main/ets/pages/HelpPage.ets
import router from '@ohos.router';

@Builder
export function HelpPageBuilder() {
  HelpPage()
}

@Entry
@Component
struct HelpPage {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column() {
        Text('How to Play')
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20, bottom: 15 })

        Scroll() {
          Column() {
            Text('1. Look at the blurred image')
              .fontSize(12)
              .fontColor('#FFFFFF')
              .margin({ bottom: 8 })
              .width('90%')

            Text('2. Guess what the picture shows')
              .fontSize(12)
              .fontColor('#FFFFFF')
              .margin({ bottom: 8 })
              .width('90%')

            Text('3. Use quick buttons or type your answer')
              .fontSize(12)
              .fontColor('#FFFFFF')
              .margin({ bottom: 8 })
              .width('90%')

            Text('4. Score points for correct guesses!')
              .fontSize(12)
              .fontColor('#28a745')
              .margin({ bottom: 8 })
              .width('90%')
          }
          .width('100%')
          .padding(10)
        }
        .width('100%')
        .layoutWeight(1)

        Button('Back to Menu')
          .width(120)
          .height(35)
          .backgroundColor('#6c757d')
          .fontColor('#FFFFFF')
          .fontSize(12)
          .margin({ bottom: 20 })
          .onClick(() => {
            this.pathStack.clear()
          })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#1a1a1a')
      .padding(10)
    }
  }
}