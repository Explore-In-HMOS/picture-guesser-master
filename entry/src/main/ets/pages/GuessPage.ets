// entry/src/main/ets/pages/GuessPage.ets
import router from '@ohos.router';
import { GameImage, GameData } from '../common/GameTypes';

@Entry
@Component
struct GuessPage {
  @State currentImage: GameImage = new GameImage();
  @State userGuess: string = '';
  @State score: number = 0;
  @State lives: number = 3;
  @State isCorrect: boolean = false;

  onBackPress(): boolean | void {
    this.restartGame();
  }

  aboutToAppear() {
    const params = router.getParams() as Record<string, number | string>;
    if (params) {
      this.score = params.currentScore as number || 0;
      this.lives = params.currentScore as number || 3;
      this.userGuess = params.userGuess as string || '';

      // Find the image and check answer
      const imageId = params.imageId as number;
      this.currentImage = this.findImageById(imageId);
      this.isCorrect = this.checkAnswer();

      // Update score
      this.updateScore();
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

      /* Button('Next Image')
         .width(140)
         .height(35)
         .backgroundColor('#007DFF')
         .fontColor('#FFFFFF')
         .fontSize(12)
         .onClick(() => {
           this.nextImage();
         })

      if (this.lives <= 0) {
        Button('Game Over - Restart')
          .width(160)
          .height(35)
          .backgroundColor('#dc3545')
          .fontColor('#FFFFFF')
          .fontSize(12)
          .margin({ top: 10 })
          .onClick(() => {
            this.restartGame();
          })
      }
      */
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#1a1a1a')
    .alignItems(HorizontalAlign.Center)
  }

  private nextImage() {
    if (this.lives <= 0) {
      this.restartGame();
      return;
    }

    router.pushUrl({
      url: 'pages/GamePage',
      params: {
        score: this.score,
        lives: this.lives
      }
    });
  }

  private getPiecesShown(): string {
    const gridSize = this.currentImage.difficulty + 1;
    return `${gridSize}x${gridSize} puzzle`;
  }

  private restartGame() {
    router.pushUrl({
      url: 'pages/Index',
      params: {
        score: 0,
        lives: 3
      }
    });
  }
}