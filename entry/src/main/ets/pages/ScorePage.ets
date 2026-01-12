
import preferences from '@ohos.data.preferences';

@Builder
export function ScorePageBuilder() {
  ScorePage()
}

@Entry
@Component
struct ScorePage {
  pathStack: NavPathStack = new NavPathStack()
  @StorageLink('lives') lives: number = 3
  @StorageLink('userGuess') userGuess: string = ' '
  @StorageLink('imageId') imageId: number = 0
  @StorageLink('score') score: number = 0
  @State highScores: number[] = [0, 0, 0, 0, 0];
  private prefs: preferences.Preferences | null = null;

  async aboutToAppear() {
    await this.loadScores();
  }

  async aboutToDisappear() {
    if (this.prefs) {
      await this.prefs.flush();
    }
  }

  onBackPress(): boolean | void {
    this.restartGame();
  }

  async loadScores() {
    try {
      this.prefs = await preferences.getPreferences(this.getUIContext()!.getHostContext()!, 'GameScores')
      const savedScores = await this.prefs.get('highScores', '0,0,0,0,0');
      this.highScores = savedScores.toString().split(',').map(score => parseInt(score));
    } catch (error) {
      console.error('Failed to load scores:', error);
    }
  }

  async saveScores() {
    if (this.prefs) {
      try {
        await this.prefs.put('highScores', this.highScores.join(','));
        await this.prefs.flush();
      } catch (error) {
        console.error('Failed to save scores:', error);
      }
    }
  }

  build() {
    NavDestination() {
      Column() {
        Text('High Scores')
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20, bottom: 15 })

        // Scores list with medals
        List({ space: 5 }) {
          ForEach(this.highScores, (score: number, index: number) => {
            ListItem() {
              Row() {
                // Medal emoji based on position
                Text(this.getMedalEmoji(index))
                  .fontSize(16)
                  .width(30)

                Text(score > 0 ? score.toString() : '---')
                  .fontSize(14)
                  .fontColor(score > 0 ? '#FFFFFF' : '#666666')
                  .layoutWeight(1)

                Text('points')
                  .fontSize(12)
                  .fontColor('#CCCCCC')
                  .opacity(score > 0 ? 1 : 0)
              }
              .width('100%')
              .padding(8)
              .backgroundColor(this.getRowColor(index))
              .borderRadius(5)
            }
          }, (score: string, index: number) => score)
        }
        .height('90%')
        .width('90%')
        .layoutWeight(1)

        // Statistics
        if (this.highScores[0] > 0) {
          Text(`Best Score: ${this.highScores[0]} points`)
            .fontSize(12)
            .fontColor('#FFD700')
            .margin({ bottom: 10 })
        }

        Button('Back to Menu')
          .width(140)
          .height(35)
          .backgroundColor('#6c757d')
          .fontColor('#FFFFFF')
          .fontSize(12)
          .margin({ bottom: 10 })
          .onClick(() => {
            this.pathStack.clear()
          })

        Button('Reset Scores')
          .width(140)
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
  }

  private getMedalEmoji(index: number): string {
    switch (index) {
      case 0:
        return '🥇';
      case 1:
        return '🥈';
      case 2:
        return '🥉';
      default:
        return `${index + 1}.`;
    }
  }

  private getRowColor(index: number): ResourceColor {
    const colors = ['#2a2a2a', '#252525', '#202020', '#1b1b1b', '#161616'];
    return colors[index] || '#1a1a1a';
  }

  private async resetScores() {
    this.highScores = [0, 0, 0, 0, 0];
    await this.saveScores();
  }

  // Method to add new score (call this from GamePage when game ends)
  async addNewScore(newScore: number): Promise<void> {
    const newScores = [...this.highScores, newScore]
      .sort((a, b) => b - a)
      .slice(0, 5);

    this.highScores = newScores;
    await this.saveScores();
  }

  private restartGame() {
    this.pathStack.pushPath({
      name: 'GamePage',
      param: this.pathStack
    })
  }
}