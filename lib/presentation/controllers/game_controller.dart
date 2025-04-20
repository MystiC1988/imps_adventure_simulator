import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:imps_adventure_simulator/models/enums/e_tarot_effect_type.dart';
import 'package:imps_adventure_simulator/models/enums/strategy_enum.dart';
import 'package:imps_adventure_simulator/models/simulator/board.dart';
import 'package:imps_adventure_simulator/models/simulator/global_effects.dart';
import 'package:imps_adventure_simulator/models/simulator/simulation_stats.dart';
import 'package:imps_adventure_simulator/presentation/controllers/app_controller.dart';
import 'package:imps_adventure_simulator/presentation/utils/snackbars_utils.dart';

class GameController extends GetxController {
  RxBool isSimulating = false.obs;

  // Simulation settings
  RxInt simulations = 0.obs;
  Rx<BigInt> bigSim = Rx<BigInt>(BigInt.zero);

  // Statistics tracking
  RxList<SimulationStats> allSimulations = <SimulationStats>[].obs;
  RxInt min80Count = 0.obs;
  RxInt min110Count = 0.obs;
  RxInt min140Count = 0.obs;
  RxInt min170Count = 0.obs;
  RxInt min200Count = 0.obs;
  RxInt min230Count = 0.obs;
  RxInt min260Count = 0.obs;
  RxInt min300Count = 0.obs;
  RxInt min = 99999999.obs;
  RxInt max = 0.obs;
  RxInt totalStars = 0.obs;
  RxInt dicesThrown = 0.obs;
  RxInt completedSimulations = 0.obs;
  RxInt percent = 0.obs;

  // Resource tracking
  RxMap<ETarotEffectType, int> obtainedCards = <ETarotEffectType, int>{}.obs;
  RxInt totalSpirit = 0.obs;
  RxInt totalMagicDust = 0.obs;
  RxInt totalMosterSoul = 0.obs;
  RxInt totalPromotioStone = 0.obs;
  RxInt totalChaosStone = 0.obs;
  RxInt totalShards3 = 0.obs;
  RxInt totalShards4 = 0.obs;
  RxInt totalShards5 = 0.obs;

  // Earned Star getters
  double get min80Percent => completedSimulations.value > 0
      ? double.parse((min80Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min110Percent => completedSimulations.value > 0
      ? double.parse((min110Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min140Percent => completedSimulations.value > 0
      ? double.parse((min140Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min170Percent => completedSimulations.value > 0
      ? double.parse((min170Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min200Percent => completedSimulations.value > 0
      ? double.parse((min200Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min230Percent => completedSimulations.value > 0
      ? double.parse((min230Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min260Percent => completedSimulations.value > 0
      ? double.parse((min260Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;
  double get min300Percent => completedSimulations.value > 0
      ? double.parse((min300Count.value * 100.0 / completedSimulations.value)
          .toStringAsFixed(2))
      : 0.0;

  int get starsAverage => completedSimulations.value > 0
      ? (totalStars.value / completedSimulations.value).round()
      : 0;

  // Resource getters

  int get spiritAverage => completedSimulations.value > 0
      ? (totalSpirit.value / completedSimulations.value).round()
      : 0;
  int get magicDustAverage => completedSimulations.value > 0
      ? (totalMagicDust.value / completedSimulations.value).round()
      : 0;
  int get monsterSoulAverage => completedSimulations.value > 0
      ? (totalMosterSoul.value / completedSimulations.value).round()
      : 0;
  int get promotionStoneAverage => completedSimulations.value > 0
      ? (totalPromotioStone.value / completedSimulations.value).round()
      : 0;
  int get chaosStoneAverage => completedSimulations.value > 0
      ? (totalChaosStone.value / completedSimulations.value).round()
      : 0;
  int get shards3Average => completedSimulations.value > 0
      ? (totalShards3.value / completedSimulations.value).round()
      : 0;
  int get shards4Average => completedSimulations.value > 0
      ? (totalShards4.value / completedSimulations.value).round()
      : 0;
  int get shards5Average => completedSimulations.value > 0
      ? (totalShards5.value / completedSimulations.value).round()
      : 0;

  // Cards Recieved getters
  int get luckyCardCount =>
      obtainedCards[ETarotEffectType.luckyCard] ?? 0.round();
  int get energyCardCount =>
      obtainedCards[ETarotEffectType.energyCard] ?? 0.round();
  int get cloudCardCount =>
      obtainedCards[ETarotEffectType.cloudCard] ?? 0.round();
  int get powerCardCount =>
      obtainedCards[ETarotEffectType.powerCard] ?? 0.round();
  int get rebirthCardCount =>
      obtainedCards[ETarotEffectType.rebirthCard] ?? 0.round();
  int get trickCardCount =>
      obtainedCards[ETarotEffectType.trickCard] ?? 0.round();
  int get copyCatCardCount =>
      obtainedCards[ETarotEffectType.copycatCard] ?? 0.round();
  int get mushroomCardCount =>
      obtainedCards[ETarotEffectType.mushroomCard] ?? 0.round();
  int get blightCardCount =>
      obtainedCards[ETarotEffectType.blightCard] ?? 0.round();

  // Method to simulate the game
  Future<void> simulate({
    required int numberOfSim,
    required int initialStars,
    required int initialDices,
    required int initialLuckyDices,
    required bool initialSmart,
    required int initialPosition,
    required int initialMLevel1,
    required int initialMLevel2,
    required int initialMLevel3,
    required ETarotEffectType activeTarot,
    required List<StrategyEnum> activeStrategies,
  }) async {
    try {
      // Reset values
      resetStats();
      AppController appController = Get.find<AppController>();
      isSimulating.value = true;
      appController.hideInformationBlock();

      simulations.value = numberOfSim;
      bigSim.value = BigInt.from(numberOfSim);

      // Crear un solo tablero reutilizable y configurarlo
      final board = Board(
        initialStars: initialStars,
        initialDices: initialDices,
        initialSpecial: initialLuckyDices,
        isSmart: initialSmart,
        initialPosition: initialPosition,
        initialMushroom1: initialMLevel1,
        initialMushroom2: initialMLevel2,
        initialMushroom3: initialMLevel3,
        activeTarot: activeTarot,
        activeStrategies: activeStrategies,
      );

      // IMPORTANTE: Configurar GlobalEffects
      GlobalEffects.set(board);

      // Proceso híbrido: primero hacemos algunas simulaciones directamente
      // para verificar que todo funciona
      final directBatchSize = numberOfSim < 50 ? numberOfSim : 50;
      int processedSims = 0;

      print(
          'Procesando primeras $directBatchSize simulaciones directamente...');
      for (int i = 0; i < directBatchSize; i++) {
        if (!isSimulating.value) break;

        board.startSimulation();
        final stats = board.getFinalStatistics();

        // Actualizar estadísticas
        totalStars.value += stats.starsEarned;
        dicesThrown.value += stats.dicesThrown;

        if (stats.starsEarned < min.value) min.value = stats.starsEarned;
        if (stats.starsEarned > max.value) max.value = stats.starsEarned;

        // Incrementar contadores
        if (stats.starsEarned >= 80) min80Count.value++;
        if (stats.starsEarned >= 110) min110Count.value++;
        if (stats.starsEarned >= 140) min140Count.value++;
        if (stats.starsEarned >= 170) min170Count.value++;
        if (stats.starsEarned >= 200) min200Count.value++;
        if (stats.starsEarned >= 230) min230Count.value++;
        if (stats.starsEarned >= 260) min260Count.value++;
        if (stats.starsEarned >= 300) min300Count.value++;

        // Recursos
        totalSpirit.value += stats.spiritEarned;
        totalMagicDust.value += stats.magicDustEarned;
        totalMosterSoul.value += stats.monsterSoul;
        totalPromotioStone.value += stats.promotionStoneEarned;
        totalChaosStone.value += stats.chaosStoneEarned;
        totalShards3.value += stats.shards3starsEarned;
        totalShards4.value += stats.shards4starsEarned;
        totalShards5.value += stats.shards5starsEarned;

        // Cartas
        for (final entry in stats.receivedCards.entries) {
          obtainedCards[entry.key] =
              (obtainedCards[entry.key] ?? 0) + entry.value;
        }

        board.restartBoard();
        processedSims++;
        completedSimulations.value++;

        if (i % 10 == 0) {
          percent.value = (processedSims * 100) ~/ numberOfSim;
          update();
          await Future.delayed(Duration.zero); // Permitir actualización UI
        }
      }

      // Continuar con el resto mediante compute para mejor rendimiento
      if (processedSims < numberOfSim) {
        print('Continuando con compute para el resto de simulaciones...');

        // Para compute, usar lotes más grandes para mejor eficiencia
        const int batchSize = 100;

        for (int batch = processedSims;
            batch < numberOfSim;
            batch += batchSize) {
          if (!isSimulating.value) break; // Permitir cancelación

          // Determinar tamaño del lote actual
          final int currentBatchSize = (batch + batchSize) > numberOfSim
              ? (numberOfSim - batch)
              : batchSize;

          // Preparar datos que necesitamos pasar al isolate
          // CLAVE: Pasamos parámetros primitivos en lugar del objeto Board
          final batchParams = {
            'initialStars': initialStars,
            'initialDices': initialDices,
            'initialLuckyDices': initialLuckyDices,
            'initialSmart': initialSmart,
            'initialPosition': initialPosition,
            'initialMLevel1': initialMLevel1,
            'initialMLevel2': initialMLevel2,
            'initialMLevel3': initialMLevel3,
            'activeTarotIndex': activeTarot.index,
            'activeStrategiesIndices':
                activeStrategies.map((s) => s.index).toList(),
            'batchSize': currentBatchSize,
          };

          // Procesamiento en isolate
          try {
            final results = await compute(_processBatchSimulation, batchParams);
            _updateStatistics(results);
          } catch (e, stack) {
            print('Error en procesamiento batch: $e');
            print(stack);
          }

          // Actualizar progreso
          processedSims += currentBatchSize;
          percent.value = (processedSims * 100) ~/ numberOfSim;

          // Permitir que Flutter actualice la UI entre lotes
          update([
            'results',
            'progress'
          ]); // IDs específicos para mejor rendimiento
          await Future.delayed(const Duration(milliseconds: 10));
        }
      }
      // Show completion notification
      SnackbarsUtils.showSuccessfullSnackbar(
        'simulation_completed'.tr,
        'simulation_completed_text'.tr,
      );
      print(
          'Simulación completa. Estrellas: ${totalStars.value}, Promedio: ${starsAverage}');
    } catch (e, stack) {
      print('Error general en simulación: $e');
      print(stack);
    } finally {
      isSimulating.value = false;
      update();
    }
  }

  // Procesa un lote de simulaciones en un isolate separado
  static Map<String, dynamic> _processBatchSimulation(
      Map<String, dynamic> params) {
    try {
      // Reconstruir estrategias desde índices
      final List<int> strategyIndices = params['activeStrategiesIndices'];
      final List<StrategyEnum> strategies =
          strategyIndices.map((index) => StrategyEnum.values[index]).toList();

      // Reconstruir tarot desde índice
      final int tarotIndex = params['activeTarotIndex'];
      final activeTarot = ETarotEffectType.values[tarotIndex];

      // Crear el tablero en este isolate
      final board = Board(
        initialStars: params['initialStars'],
        initialDices: params['initialDices'],
        initialSpecial: params['initialLuckyDices'],
        isSmart: params['initialSmart'],
        initialPosition: params['initialPosition'],
        initialMushroom1: params['initialMLevel1'],
        initialMushroom2: params['initialMLevel2'],
        initialMushroom3: params['initialMLevel3'],
        activeTarot: activeTarot,
        activeStrategies: strategies,
      );

      // CRUCIAL: Inicializar GlobalEffects para este isolate
      GlobalEffects.set(board);

      final batchSize = params['batchSize'];

      int totalStars = 0;
      int minStars = 999999;
      int maxStars = 0;
      int dicesCount = 0;

      int min80Count = 0;
      int min110Count = 0;
      int min140Count = 0;
      int min170Count = 0;
      int min200Count = 0;
      int min230Count = 0;
      int min260Count = 0;
      int min300Count = 0;

      int totalSpirit = 0;
      int totalMagicDust = 0;
      int totalMonsterSoul = 0;
      int totalPromotionStone = 0;
      int totalChaosStone = 0;
      int totalShards3 = 0;
      int totalShards4 = 0;
      int totalShards5 = 0;

      // Usamos un Map<int, int> para evitar problemas de serialización con enums
      Map<int, int> cardCountsByIndex = {};

      for (int i = 0; i < batchSize; i++) {
        board.startSimulation();
        final stats = board.getFinalStatistics();

        // Acumular estadísticas
        totalStars += stats.starsEarned;
        dicesCount += stats.dicesThrown;

        // Encontrar mínimo y máximo
        if (stats.starsEarned < minStars) minStars = stats.starsEarned;
        if (stats.starsEarned > maxStars) maxStars = stats.starsEarned;

        // Contar probabilidades (como en test_simulator)
        if (stats.starsEarned >= 80) min80Count++;
        if (stats.starsEarned >= 110) min110Count++;
        if (stats.starsEarned >= 140) min140Count++;
        if (stats.starsEarned >= 170) min170Count++;
        if (stats.starsEarned >= 200) min200Count++;
        if (stats.starsEarned >= 230) min230Count++;
        if (stats.starsEarned >= 260) min260Count++;
        if (stats.starsEarned >= 300) min300Count++;

        // Acumular recursos
        totalSpirit += stats.spiritEarned;
        totalMagicDust += stats.magicDustEarned;
        totalMonsterSoul += stats.monsterSoul;
        totalPromotionStone += stats.promotionStoneEarned;
        totalChaosStone += stats.chaosStoneEarned;
        totalShards3 += stats.shards3starsEarned;
        totalShards4 += stats.shards4starsEarned;
        totalShards5 += stats.shards5starsEarned;

        // Contar cartas usando índices para serialización
        for (final entry in stats.receivedCards.entries) {
          int cardIndex = (entry.key as ETarotEffectType).index;
          cardCountsByIndex[cardIndex] =
              (cardCountsByIndex[cardIndex] ?? 0) + entry.value;
        }

        board.restartBoard();
      }

      return {
        'totalStars': totalStars,
        'dicesCount': dicesCount,
        'minStars': minStars,
        'maxStars': maxStars,
        'min80Count': min80Count,
        'min110Count': min110Count,
        'min140Count': min140Count,
        'min170Count': min170Count,
        'min200Count': min200Count,
        'min230Count': min230Count,
        'min260Count': min260Count,
        'min300Count': min300Count,
        'totalSpirit': totalSpirit,
        'totalMagicDust': totalMagicDust,
        'totalMonsterSoul': totalMonsterSoul,
        'totalPromotionStone': totalPromotionStone,
        'totalChaosStone': totalChaosStone,
        'totalShards3': totalShards3,
        'totalShards4': totalShards4,
        'totalShards5': totalShards5,
        'cardCountsByIndex': cardCountsByIndex,
        'batchSize': batchSize,
      };
    } catch (e, stack) {
      print('Error en isolate: $e');
      print(stack);
      return {
        'error': e.toString(),
        'batchSize': 0,
      };
    }
  }

  // Actualiza las estadísticas con los resultados de un lote
  void _updateStatistics(Map<String, dynamic> results) {
    if (results.containsKey('error')) {
      print('Error recibido de compute: ${results['error']}');
      return;
    }

    totalStars.value += results['totalStars'] as int;
    dicesThrown.value += results['dicesCount'] as int;

    if ((results['minStars'] as int) < min.value) {
      min.value = results['minStars'] as int;
    }

    if ((results['maxStars'] as int) > max.value) {
      max.value = results['maxStars'] as int;
    }

    min80Count.value += results['min80Count'] as int;
    min110Count.value += results['min110Count'] as int;
    min140Count.value += results['min140Count'] as int;
    min170Count.value += results['min170Count'] as int;
    min200Count.value += results['min200Count'] as int;
    min230Count.value += results['min230Count'] as int;
    min260Count.value += results['min260Count'] as int;
    min300Count.value += results['min300Count'] as int;

    totalSpirit.value += results['totalSpirit'] as int;
    totalMagicDust.value += results['totalMagicDust'] as int;
    totalMosterSoul.value += results['totalMonsterSoul'] as int;
    totalPromotioStone.value += results['totalPromotionStone'] as int;
    totalChaosStone.value += results['totalChaosStone'] as int;
    totalShards3.value += results['totalShards3'] as int;
    totalShards4.value += results['totalShards4'] as int;
    totalShards5.value += results['totalShards5'] as int;

    int batchSize = results['batchSize'] as int? ?? 0;
    completedSimulations.value += batchSize;

    print(
        "Simulaciones completadas: ${completedSimulations.value}/${simulations.value}");

    // Cartas: convertir índices a objetos ETarotEffectType
    final Map<int, int> cardCountsByIndex =
        Map<int, int>.from(results['cardCountsByIndex'] ?? {});
    for (final entry in cardCountsByIndex.entries) {
      final cardType = ETarotEffectType.values[entry.key];
      obtainedCards[cardType] = (obtainedCards[cardType] ?? 0) + entry.value;
    }
  }

  // Reset all statistics
  void resetStats() {
    allSimulations.clear();
    min80Count.value = 0;
    min110Count.value = 0;
    min140Count.value = 0;
    min170Count.value = 0;
    min200Count.value = 0;
    min230Count.value = 0;
    min260Count.value = 0;
    min300Count.value = 0;
    min.value = 99999999;
    max.value = 0;
    totalStars.value = 0;
    dicesThrown.value = 0;
    obtainedCards.clear();
    totalSpirit.value = 0;
    totalMagicDust.value = 0;
    totalMosterSoul.value = 0;
    totalPromotioStone.value = 0;
    totalChaosStone.value = 0;
    totalShards3.value = 0;
    totalShards4.value = 0;
    totalShards5.value = 0;
    completedSimulations.value = 0;
    percent.value = 0;
    isSimulating.value = false;
  }

  // Cancel ongoing simulation
  void cancelSimulation() {
    isSimulating.value = false;
  }
}
