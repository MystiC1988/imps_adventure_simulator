import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/simulator/board.dart';

void main() {
  print("=========================================================");
  print("=========================================================");
  print("GAME BEGIN");
  print(
      "[ initialStars: 0 | initialDices: 78 | initialSpecialDices: 0 | smartThrow: true | mushroom1: 1, | mushroom2: 1, | mushroom3: 1, activeTarot: null");
  print("=========================================================");
  print("=========================================================");

  int total = 0;
  int dices = 0;
  final numSimulations = 100000;

  final board = Board(
    initialStars: 0,
    initialDices: 78,
    initialSpecial: 0,
    isSmart: true,
    initialPosition: 0,
    initialMushroom1: 1,
    initialMushroom2: 1,
    initialMushroom3: 1,
    activeTarot: null,
    activeStrategies: [
      StrategyEnum.baseSmart,
      StrategyEnum.normalDice,
      StrategyEnum.lookForDices
    ],
  );

  print("Ejecutando $numSimulations simulaciones...");

  final stopwatch = Stopwatch()..start();

  for (int i = 0; i < numSimulations; i++) {
    board.startSimulation();

    final stats = board.getFinalStatistics();

    // Contar cuántas veces se obtienen más de 200 estrellas
    if (stats.starsEarned >= 200) {
      total++;
    }

    dices += stats.dicesThrown;
    board.restartBoard();

    // Mostrar progreso cada 1000 simulaciones
    if ((i + 1) % 1000 == 0) {
      print("Completadas ${i + 1} simulaciones");
    }
  }

  stopwatch.stop();

  print("=========================================================");
  print("RESULTADOS:");
  print("Tiempo total: ${stopwatch.elapsedMilliseconds / 1000} segundos");
  print(
      "Probabilidad de obtener ≥ 200 estrellas: ${(total / numSimulations * 100).toStringAsFixed(2)}%");
  print(
      "Promedio de dados lanzados: ${(dices / numSimulations).toStringAsFixed(2)}");
  print("=========================================================");

  print("------------------------------------");
  print("CARTAS DE TAROT RECIBIDAS:");
  print("------------------------------------");
  for (ETarotEffectType item in ETarotEffectType.values) {
    final count = board.getFinalStatistics().receivedCards[item] ?? 0;
    print("[$item : $count]");
  }
  print("------------------------------------");

  print("=========================================================");
  print("GAME OVER");
  print("=========================================================");
}
