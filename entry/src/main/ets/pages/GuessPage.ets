// entry/src/main/ets/pages/GuessPage.ets
import router from '@ohos.router';
import { GameImage, GameData } from '../common/GameTypes';

@Builder
export function GuessPageBuilder() {
  GuessPage()
}

@Entry
@Component
struct GuessPage {
  @State currentImage: GameImage = new GameImage();
  pathStack: NavPathStack = new NavPathStack()
  @StorageLink('lives') lives: number = 3
  @StorageLink('userGuess') userGuess: string = ' '
  @StorageLink('imageId') imageId: number = 0
  @StorageLink('score') score: number = 0
  @State isCorrect: boolean = false;

  onBackPress(): boolean | void {
    this.restartGame();
  }

  aboutToAppear() {

    this.currentImage = this.findImageById(this.imageId);
    this.isCorrect = this.checkAnswer();

    // Update score
    this.updateScore();
    //}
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

  private checkAnswer(): boolean {
    return this.userGuess.toLowerCase() === this.currentImage.correctAnswer.toLowerCase();
  }

  private updateScore() {
    if (this.isCorrect) {
      this.score += this.currentImage.difficulty * 10;
    } else {
      this.score = Math.max(0, this.score - 5);
      this.lives -= 1;
    }
  }

  build() {
    NavDestination() {
      Column() {
        Text(this.isCorrect ? 'Correct! 🎉' : 'Wrong! 😞')
          .fontSize(18)
          .fontColor(this.isCorrect ? '#28a745' : '#dc3545')
          .fontWeight(FontWeight.Bold)
          .margin({ top: 10, bottom: 10 })

        Image(this.currentImage.originalImage)
          .width(120)
          .height(120)
          .objectFit(ImageFit.Contain)
          .margin({ bottom: 15 })
          .onClick(() => {
            this.nextImage();
          })
        Text(`Score: ${this.score} | Lives: ${this.lives}`)
          .fontSize(12)
          .fontColor('#CCCCCC')
          .margin({ bottom: 40 })
        Text(`Correct answer: ${this.currentImage.correctAnswer}`)
          .fontSize(14)
          .fontColor('#28a745')
          .margin({ bottom: 30 })
        Text(`Correct answer: ${this.currentImage.correctAnswer}`)
          .fontSize(12)
          .fontColor('#28a745')
          .margin({ bottom: 10 })

        Text(`Pieces shown: ${this.getPiecesShown()}`)
          .fontSize(10)
          .fontColor('#CCCCCC')

      }
      .width('100%')
      .height('100%')
      .backgroundColor('#1a1a1a')
      .alignItems(HorizontalAlign.Center)
    }
  }

  private nextImage() {
    if (this.lives <= 0) {
      this.restartGame();
      return;
    }
    this.pathStack.pushPath({
      name: 'GamePage',
      param: this.pathStack
    })
  }

  private getPiecesShown(): string {
    const gridSize = this.currentImage.difficulty + 1;
    return `${gridSize}x${gridSize} puzzle`;
  }

  private restartGame() {

    this.pathStack.pushPath({
      name: 'Index',
      param: this.pathStack
    })
  }
}