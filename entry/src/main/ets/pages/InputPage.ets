import router from '@ohos.router';
import { GameData, GameImage } from '../common/GameTypes';
import { ArcButton, ArcButtonOptions, ArcButtonPosition, ArcButtonStyleMode } from '@kit.ArkUI';

@Builder
export function InputPageBuilder() {
  InputPage()
}

@Entry
@Component
export struct InputPage {
  @State userInput: string = ''
  @State currentImage: GameImage = new GameImage();
  @StorageLink('lives') lives: number = 3
  @StorageLink('imageId') imageId: number = 0
  @StorageLink('score') score: number = 0
  @StorageLink('userGuess') userGuess: string = ' '
  @State isCorrect: boolean = false;
  pathStack: NavPathStack = new NavPathStack()

  aboutToAppear() {
    this.currentImage = this.findImageById(this.imageId);
  }

  build() {
    NavDestination() {
      Column() {
        TextInput({ text: this.userInput, placeholder: 'Enter Your Guess...' })
          .onChange((val: string) => this.userInput = val)
          .width('100%')
          .height('25%')
          .padding({ left: '2%', right: '2%' })

        Blank().height('25%')

        ArcButton({
          options: new ArcButtonOptions({
            label: 'Submit',
            position: ArcButtonPosition.BOTTOM_EDGE,
            styleMode: ArcButtonStyleMode.EMPHASIZED_LIGHT,
            onClick: () => {
              if (this.userInput.trim() !== '') {
                this.pathStack.pushPath({
                  name: 'GuessPage',
                  param: this.pathStack
                })
              }
            }
          })
        })
      }
      .width('100%')
      .height('100%')
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.End)

    }
  }

  private findImageById(id: number): GameImage {
    const database = GameData.getImageDatabase();
    return database.find(img => img.id === id) || this.createFallbackImage();
  }

  private createFallbackImage(): GameImage {
    return {
      id: 0,
      originalImage: $r('app.media.placeholder'),
      correctAnswer: 'Unknown',
      category: 'Default',
      difficulty: 1
    };
  }
}