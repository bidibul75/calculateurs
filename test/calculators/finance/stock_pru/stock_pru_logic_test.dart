import 'package:calculators/calculators/finance/stock_pru/models/stock_pru_state.dart';
import 'package:calculators/calculators/finance/stock_pru/services/stock_pru_logic.dart';
import 'package:calculators/utils/i18n/local_number_symbols.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

void main() {
  setUpAll(() {
    if (GetIt.I.isRegistered<LocalNumberSymbols>()) {
      GetIt.I.unregister<LocalNumberSymbols>();
    }
    final symbols = LocalNumberSymbols();
    symbols.updateFromLocale('en_US');
    GetIt.I.registerSingleton<LocalNumberSymbols>(symbols);
  });

  tearDownAll(() async {
    await GetIt.I.reset();
  });

  group('StockPruLogic classic mode', () {
    test('computes new PRU after reinforcement with fees', () {
      final values = StockPruLogic.convert(
        input: '10',
        activeField: StockPruField.fees,
        mode: StockPruMode.classic,
        currentQty: '50',
        currentPru: '100',
        buyQty: '50',
        buyPrice: '80',
        fees: '0',
        targetPru: '0',
      );

      expect(values.currentQty, '50');
      expect(values.currentPru, '100');
      expect(values.buyQty, '50');
      expect(values.buyPrice, '80');
      expect(values.fees, '10');
      expect(values.newQty, '100');
      expect(values.newPru, '90.1');
      expect(values.totalInvested, '9,010');
      expect(values.pruVariationPercent, '-9.9');
      expect(values.errorKey, isNull);
    });

    test('computes new PRU without fees', () {
      final values = StockPruLogic.convert(
        input: '50',
        activeField: StockPruField.buyQty,
        mode: StockPruMode.classic,
        currentQty: '50',
        currentPru: '100',
        buyQty: '0',
        buyPrice: '70',
        fees: '0',
        targetPru: '0',
      );

      expect(values.newQty, '100');
      expect(values.newPru, '85');
      expect(values.totalInvested, '8,500');
      expect(values.pruVariationPercent, '-15');
    });
  });

  group('StockPruLogic target mode', () {
    test('computes shares and capital for average-down objective', () {
      // 50 @ 100, buyPrice 70, target 80 => n = 50*(100-80)/(80-70) = 100, capital = 7000
      final values = StockPruLogic.convert(
        input: '80',
        activeField: StockPruField.targetPru,
        mode: StockPruMode.target,
        currentQty: '50',
        currentPru: '100',
        buyQty: '0',
        buyPrice: '70',
        fees: '0',
        targetPru: '0',
      );

      expect(values.sharesToBuy, '100');
      expect(values.capitalNeeded, '7,000');
      expect(values.errorKey, isNull);
    });

    test('includes fees in capital needed', () {
      final values = StockPruLogic.convert(
        input: '25',
        activeField: StockPruField.fees,
        mode: StockPruMode.target,
        currentQty: '50',
        currentPru: '100',
        buyQty: '0',
        buyPrice: '70',
        fees: '0',
        targetPru: '80',
      );

      expect(values.sharesToBuy, '100');
      expect(values.capitalNeeded, '7,025');
      expect(values.errorKey, isNull);
    });

    test('rejects impossible target when buy price is not below current PRU', () {
      final values = StockPruLogic.convert(
        input: '80',
        activeField: StockPruField.targetPru,
        mode: StockPruMode.target,
        currentQty: '50',
        currentPru: '100',
        buyQty: '0',
        buyPrice: '110',
        fees: '0',
        targetPru: '0',
      );

      expect(values.errorKey, 'stockPruErrorImpossibleTarget');
      expect(values.sharesToBuy, '0');
    });

    test('rejects target equal to buy price', () {
      final values = StockPruLogic.convert(
        input: '70',
        activeField: StockPruField.targetPru,
        mode: StockPruMode.target,
        currentQty: '50',
        currentPru: '100',
        buyQty: '0',
        buyPrice: '70',
        fees: '0',
        targetPru: '0',
      );

      expect(values.errorKey, 'stockPruErrorTargetEqualsPrice');
    });
  });
}
