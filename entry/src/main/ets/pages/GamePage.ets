// entry/src/main/ets/pages/GamePage.ets
import router from '@ohos.router';
import { GameImage, GameData, JigsawPiece } from '../common/GameTypes';
import { ArcButton, ArcButtonOptions, ArcButtonPosition, ArcButtonStyleMode, ColorMetrics } from '@kit.ArkUI';
import { RandomGenerator } from '../utils/RandomGenerator';

@Entry
@Component
struct GamePage {
  @State currentImage: GameImage = this.getInitialImage();
  @State score: number = 0;
  @State lives: number = 3;
  @State jigsawPieces: JigsawPiece[] = [];
  @State gridSize: number = 2;
  private imageDatabase: GameImage[] = GameData.getImageDatabase();

  aboutToAppear() {
    const params = router.getParams() as Record<string, number>;
    if (params) {
      this.score = params.score || this.score;
      this.lives = params.lives || this.lives;
      this.currentImage = this.getRandomImage();
      this.generateJigsawPuzzle();
    } else {
      this.generateJigsawPuzzle();
    }
  }

  private getInitialImage(): GameImage {
    const database = GameData.getImageDatabase();
    return database && database.length > 0 ? database[0] : this.createFallbackImage();
  }

  private getRandomImage(): GameImage {
    if (!this.imageDatabase || this.imageDatabase.length === 0) {
      return this.createFallbackImage();
    }
    const randomIndex = Math.floor(RandomGenerator.random() * this.imageDatabase.length);
    return this.imageDatabase[randomIndex];
  }

  private generateJigsawPuzzle() {
    this.gridSize = this.currentImage.difficulty + 1; // 2, 3, or 4
    this.jigsawPieces = GameData.generateJigsawPieces(this.currentImage.difficulty);
  }

  private createFallbackImage(): GameImage {
    return {
      id: 0,
      originalImage: $r('app.media.placeholder'),
      correctAnswer: 'Placeholder',
      category: 'Default',
      difficulty: 1
    };
  }

  build() {
    Column() {
      this.BuildHeader()
      this.BuildJigsawArea()
      this.BuildControls()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }

  @Builder
  BuildHeader() {
    Row() {
      Text(`Score: ${this.score}`)
        .fontSize(12)
        .fontColor('#FFFFFF')
        .layoutWeight(1)

      Text(`Lives: ${this.lives}`)
        .fontSize(12)
        .fontColor(this.lives > 1 ? '#28a745' : '#dc3545')

      Text(`Pieces: ${this.gridSize}x${this.gridSize}`)
        .fontSize(10)
        .fontColor('#CCCCCC')
        .margin({ left: 8 })
    }
    .width('95%')
    .padding({ top: 8, bottom: 4 })
  }

  @Builder
  BuildJigsawArea() {
    Column() {
      Text('What is this?')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .margin({ bottom: 10 })

      // Jigsaw Puzzle Grid
      Grid() {
        ForEach(this.jigsawPieces, (piece: JigsawPiece) => {
          GridItem() {
            this.BuildJigsawPiece(piece)
          }
          .width('100%')
          .height('100%')
        })
      }
      .columnsTemplate(this.generateColumnsTemplate())
      .rowsTemplate(this.generateRowsTemplate())
      .columnsGap(2)
      .rowsGap(2)
      .width(120)
      .height(120)
      .border({ width: 2, color: '#333333' })
      .backgroundColor('#1a1a1a')
      .margin({ bottom: 10 })

      Text(`Visible: ${this.getVisiblePiecesCount()}/${this.jigsawPieces.length} pieces`)
        .fontSize(10)
        .fontColor('#888888')
    }
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  BuildJigsawPiece(piece: JigsawPiece) {
    Stack() {
      if (piece.showPiece) {
        // Show the actual image piece
        Image(this.currentImage.originalImage)
          .width(240) // Double size for cropping
          .height(240)
          .objectFit(ImageFit.Cover)
          .margin({
            left: -piece.offsetX * 2.4, // Adjust for scaling
            top: -piece.offsetY * 2.4
          })
      } else {
        // Show empty puzzle piece
        Shape() {
          Rect()
            .width('100%')
            .height('100%')
            .fill('#333333')
            .stroke('#555555')
            .strokeWidth(1)
        }
        .width('70%')
        .height('70%')
        .fill('#000000')

      }
    }
    .width('100%')
    .height('100%')
    .clip(true)
    .border({ width: 1, color: piece.showPiece ? '#666666' : '#444444' })
  }

  @Builder
  BuildControls() {
    ArcButton({
      options: new ArcButtonOptions({
        label: 'Make a Guess',
        position: ArcButtonPosition.BOTTOM_EDGE,
        styleMode: ArcButtonStyleMode.CUSTOM,
        backgroundColor: ColorMetrics.resourceColor('#50707070'),
        onClick: () => {
          this.navigateToGuessPage();
        }
      })
    })
  }

  private generateColumnsTemplate(): string {
    return '1fr '.repeat(this.gridSize).trim();
  }

  private generateRowsTemplate(): string {
    return '1fr '.repeat(this.gridSize).trim();
  }

  private getVisiblePiecesCount(): number {
    return this.jigsawPieces.filter(piece => piece.showPiece).length;
  }

  private navigateToGuessPage() {
    router.pushUrl({
      url: 'pages/InputPage',
      params: {
        imageId: this.currentImage.id,
        currentScore: this.score,
        currentLives: this.lives
      }
    });
  }

}