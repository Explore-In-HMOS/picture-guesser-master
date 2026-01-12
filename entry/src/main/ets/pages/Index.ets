import { MainMenuItem } from '../common/MainMenuItem';
import { mainMenuItems } from '../viewModel/MainMenuItems';
import {
  ArcList,
  ArcListItem,
  ArcListAttribute,
  ArcListItemAttribute,
  ComponentContent,
  LengthMetrics
} from '@kit.ArkUI';

AppStorage.setOrCreate('lives', 3);
AppStorage.setOrCreate('imageId', 0);
AppStorage.setOrCreate('userGuess', ' ');
AppStorage.setOrCreate('score', 0);

@Entry
@Component
struct Index {
  @State mainMenuItems: MainMenuItem[] = mainMenuItems
  context: UIContext = this.getUIContext()
  pathStack: NavPathStack = new NavPathStack()
  @StorageLink('userGuess') userGuess: string = ' '
  @StorageLink('lives') lives: number = 3
  @StorageLink('score') score: number = 0
  @StorageLink('imageId') imageId: number = 0
  private watchSize: string = '430px'
  private listSize: string = '400px'

  build() {
    Navigation(this.pathStack) {
      Column() {
        Text('Picture Guess Master')
        Stack() {
          ArcList({ initialIndex: 0}) {
            ForEach(this.mainMenuItems, (item: MainMenuItem, index: number) => {
              ArcListItem() {
                Button({ type: ButtonType.Capsule }) {
                  Row() {
                    Text(`${item.name}`)
                      .fontWeight(FontWeight.Bold)
                  }
                  .justifyContent(FlexAlign.Center)
                  .width('100%')
                }
                .width(this.listSize)
                .height('10%')
                .fontColor(Color.Black)
                .focusable(true)
                .focusOnTouch(true)
                .backgroundColor('#f0f8ff')
              }.align(Alignment.Center).onClick(() => {
                this.pathStack.pushPath({
                  name: item.url,
                  param: this.pathStack
                })
              })
            }, (item: string, index: number) => item)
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
    }.hideTitleBar(true)
  }
}