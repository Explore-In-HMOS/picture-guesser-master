// entry/src/main/ets/pages/Index.ets
import router from '@ohos.router';
import { MainMenuItem } from '../common/MainMenuItem';
import { mainMenuItems } from '../viewModel/MainMenuItems';
import { ArcList, ArcListItem, ArcListAttribute, ArcListItemAttribute , ComponentContent, LengthMetrics } from '@kit.ArkUI';

@Builder
function buildText() {
  Column() {
    Text('Picture Guess Master')
      .fontSize('36px')
      .fontWeight(FontWeight.Bold)
  }
}

@Entry
@Component
struct Index {
  @State mainMenuItems: MainMenuItem[] = mainMenuItems
  context: UIContext = this.getUIContext()
  tabBar1: ComponentContent<Object> = new ComponentContent(this.context, wrapBuilder(buildText));
  private watchSize: string = '466px'
  private listSize: string = '410px'

  build() {
    Column() {
      Stack() {
        ArcList({ initialIndex: 0, header: this.tabBar1 }) {
          ForEach(this.mainMenuItems, (item: MainMenuItem) => {
            ArcListItem() {
              Button({ type: ButtonType.Capsule }) {
                Row() {
                  Text(`${item.name}`)
                    .fontSize('36px')
                    .fontColor(Color.Black)
                    .fontWeight(FontWeight.Bold)
                }
                .justifyContent(FlexAlign.Center)
                .width('100%')
              }
              .width(this.listSize)
              .height('100px')
              .fontSize('24px')
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
              .focusable(true)
              .opacity(0.9)
              .focusOnTouch(true)
              .backgroundColor('#f0f8ff')
            }.align(Alignment.Center).onClick(() => {
              router.pushUrl({ url: item.url
              ,
                params: {
                  score: 0,
                  lives: 3
                }
              })

            })

          }, (item: string, index: number) => item + index)
        }
        .space(LengthMetrics.px(10))
        .borderRadius(this.watchSize)
        .focusable(true)
        .focusOnTouch(true)
        .defaultFocus(true)
      }
      .align(Alignment.Center)
      .width(this.watchSize)
      .height(this.watchSize)
      .border({ color: Color.Black, width: 3 })
      .borderRadius(this.watchSize)
    }
    .height('100%')
    .width('100%')
  }
}