import { RandomGenerator } from '../utils/RandomGenerator';

// entry/src/main/ets/common/GameTypes.ets
export class GameImage {
  id: number = 0;
  originalImage: Resource = $r('app.media.placeholder');
  correctAnswer: string = '';
  category: string = '';
  difficulty: number = 1;
}

export class JigsawPiece {
  pieceIndex: number = 0;
  offsetX: number = 0;
  offsetY: number = 0;
  showPiece: boolean = false;
}

export class GameData {
  static getImageDatabase(): GameImage[] {
    try {
      return [
        {
          id: 1,
          originalImage: $r('app.media.cat'),
          correctAnswer: 'Cat',
          category: 'Animals',
          difficulty: 1 // Light blur
        },
        {
          id: 2,
          originalImage: $r('app.media.car'),
          correctAnswer: 'Car',
          category: 'Vehicles',
          difficulty: 2 // Medium blur
        },
        {
          id: 3,
          originalImage: $r('app.media.ball'),
          correctAnswer: 'Ball',
          category: 'Sports',
          difficulty: 3 // Heavy blur
        },
        {
          id: 4,
          originalImage: $r('app.media.tree'),
          correctAnswer: 'Tree',
          category: 'Nature',
          difficulty: 2 // Medium blur
        },
        {
          id: 5,
          originalImage: $r('app.media.phone'),
          correctAnswer: 'Phone',
          category: 'Electronics',
          difficulty: 3 // Heavy blur
        },
        {
          id: 6,
          originalImage: $r('app.media.house'),
          correctAnswer: 'House',
          category: 'Buildings',
          difficulty: 1 // Light blur
        },
        {
          id: 7,
          originalImage: $r('app.media.apple'),
          correctAnswer: 'Apple',
          category: 'Food',
          difficulty: 2 // Medium blur
        },
        {
          id: 8,
          originalImage: $r('app.media.book'),
          correctAnswer: 'Book',
          category: 'Objects',
          difficulty: 1 // Light blur
        },
        {
          id: 9,
          originalImage: $r('app.media.computer'),
          correctAnswer: 'Computer',
          category: 'Electronics',
          difficulty: 1 // Light blur
        }
      ];
    } catch (error) {
      console.error('Error loading image database:', error);
      return [];
    }
  }


  static getQuickOptions(): string[] {
    return ['Cat', 'Car', 'Ball', 'Tree', 'Phone', 'Dog', 'House', 'Book', 'Apple', 'Food'];
  }

  static generateJigsawPieces(difficulty: number): JigsawPiece[] {
    const gridSize = difficulty + 1;
    const pieces: JigsawPiece[] = [];

    for (let i = 0; i < gridSize * gridSize; i++) {
      pieces.push({
        pieceIndex: i,
        offsetX: (i % gridSize) * (100 / gridSize),
        offsetY: Math.floor(i / gridSize) * (100 / gridSize),
        showPiece: RandomGenerator.random() > (0.3 * difficulty)
      });
    }

    // Ensure at least 1 piece is visible
    if (!pieces.some(piece => piece.showPiece)) {
      const randomIndex = Math.floor(RandomGenerator.random() * pieces.length);
      pieces[randomIndex].showPiece = true;
    }

    return GameData.shuffleArray(pieces);
  }

  private static shuffleArray<T>(array: T[]): T[] {
    const newArray = [...array];
    for (let i = newArray.length - 1; i > 0; i--) {
      const j = Math.floor(RandomGenerator.random() * (i + 1));
      let generatedDestructArray_1 = [newArray[j], newArray[i]];
      newArray[i] = generatedDestructArray_1[0];
      newArray[j] = generatedDestructArray_1[1];
    }
    return newArray;
  }
}