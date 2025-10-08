// Add this to your GameTypes.ets file
export class RandomGenerator {
  private static _seed: number = Date.now();

  static setSeed(newSeed: number): void {
    RandomGenerator._seed = newSeed;
  }

  static random(): number {
    // Linear Congruential Generator
    RandomGenerator._seed = (RandomGenerator._seed * 9301 + 49297) % 233280;
    return RandomGenerator._seed / 233280;
  }

  static randomBetween(min: number, max: number): number {
    return min + RandomGenerator.random() * (max - min);
  }

  static randomBoolean(probability: number = 0.5): boolean {
    return RandomGenerator.random() < probability;
  }
}