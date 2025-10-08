import router from '@ohos.router';
import { GameData, GameImage } from '../common/GameTypes';
import { ArcButton, ArcButtonOptions, ArcButtonPosition, ArcButtonStyleMode } from '@kit.ArkUI';

@Entry
@Component
export struct InputPage {
  @State userInput: string = ''
  @State currentImage: GameImage = new GameImage();
  @State userGuess: string = '';
  @State score: number = 0;
  @State lives: number = 3;
  @State isCorrect: boolean = false;

  aboutToAppear() {
    const params = router.getParams() as Record<string, number | string>;
    if (params) {
      this.score = params.currentScore as number || 0;
      this.lives = params.currentLives as number || 3;
      this.userGuess = params.userGuess as string || '';

      // Find the image and check answer
      const imageId = params.userGuess as number;
      this.currentImage = this.findImageById(imageId);

    }
  }

  build() {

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
              router.pushUrl({
                url: 'pages/GuessPage',
                params: { userGuess: this.userInput, imageId: this.currentImage.id }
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