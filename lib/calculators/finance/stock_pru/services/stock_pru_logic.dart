import 'package:decimal/decimal.dart';
import 'package:rational/rational.dart';

import '../../../../utils/extensions/string_extensions.dart';
import '../models/stock_pru_state.dart';

/// Snapshot of PRU calculation outputs.
class StockPruValues {
  final String currentQty;
  final String currentPru;
  final String buyQty;
  final String buyPrice;
  final String fees;
  final String targetPru;
  final String newQty;
  final String newPru;
  final String totalInvested;
  final String pruVariationPercent;
  final String sharesToBuy;
  final String capitalNeeded;
  final String? errorKey;

  const StockPruValues({
    required this.currentQty,
    required this.currentPru,
    required this.buyQty,
    required this.buyPrice,
    required this.fees,
    required this.targetPru,
    required this.newQty,
    required this.newPru,
    required this.totalInvested,
    required this.pruVariationPercent,
    required this.sharesToBuy,
    required this.capitalNeeded,
    this.errorKey,
  });
}

/// Business logic for average cost (PRU) and reinforcement sizing.
///
/// Classic mode:
///   totalInvested = currentQty × currentPru + buyQty × buyPrice + fees
///   newQty = currentQty + buyQty
///   newPru = totalInvested / newQty
///   variation% = (newPru − currentPru) / currentPru × 100
///
/// Target mode (shared buyPrice as purchase course; fees on capital only):
///   sharesToBuy = currentQty × (currentPru − targetPru) / (targetPru − buyPrice)
///   capitalNeeded = sharesToBuy × buyPrice + fees
class StockPruLogic {
  static final Rational _hundred = Rational.fromInt(100);
  static final Rational _zero = Rational.zero;

  static StockPruValues convert({
    required String input,
    required StockPruField activeField,
    required StockPruMode mode,
    required String currentQty,
    required String currentPru,
    required String buyQty,
    required String buyPrice,
    required String fees,
    required String targetPru,
  }) {
    final edited = _parse(input);

    String nextCurrentQty = currentQty;
    String nextCurrentPru = currentPru;
    String nextBuyQty = buyQty;
    String nextBuyPrice = buyPrice;
    String nextFees = fees;
    String nextTargetPru = targetPru;

    if (edited != null) {
      switch (activeField) {
        case StockPruField.currentQty:
          nextCurrentQty = input;
        case StockPruField.currentPru:
          nextCurrentPru = input;
        case StockPruField.buyQty:
          nextBuyQty = input;
        case StockPruField.buyPrice:
          nextBuyPrice = input;
        case StockPruField.fees:
          nextFees = input;
        case StockPruField.targetPru:
          nextTargetPru = input;
      }
    }

    if (mode == StockPruMode.classic) {
      return _classic(
        currentQty: nextCurrentQty,
        currentPru: nextCurrentPru,
        buyQty: nextBuyQty,
        buyPrice: nextBuyPrice,
        fees: nextFees,
        targetPru: nextTargetPru,
        activeField: activeField,
        input: input,
      );
    }

    return _target(
      currentQty: nextCurrentQty,
      currentPru: nextCurrentPru,
      buyQty: nextBuyQty,
      buyPrice: nextBuyPrice,
      fees: nextFees,
      targetPru: nextTargetPru,
      activeField: activeField,
      input: input,
    );
  }

  static StockPruValues _classic({
    required String currentQty,
    required String currentPru,
    required String buyQty,
    required String buyPrice,
    required String fees,
    required String targetPru,
    required StockPruField activeField,
    required String input,
  }) {
    final qty = _parse(currentQty) ?? _zero;
    final pru = _parse(currentPru) ?? _zero;
    final buy = _parse(buyQty) ?? _zero;
    final price = _parse(buyPrice) ?? _zero;
    final fee = _parse(fees) ?? _zero;

    final existingCost = qty * pru;
    final purchaseCost = buy * price;
    final totalInvested = existingCost + purchaseCost + fee;
    final newQty = qty + buy;

    Rational newPru = _zero;
    Rational variation = _zero;
    String? errorKey;

    if (newQty > _zero) {
      newPru = totalInvested / newQty;
      if (pru != _zero) {
        variation = ((newPru - pru) / pru) * _hundred;
      }
    } else if (buy > _zero || qty > _zero) {
      errorKey = 'stockPruErrorInvalidQty';
    }

    return StockPruValues(
      currentQty: _fieldValue(StockPruField.currentQty, activeField, input, currentQty),
      currentPru: _fieldValue(StockPruField.currentPru, activeField, input, currentPru),
      buyQty: _fieldValue(StockPruField.buyQty, activeField, input, buyQty),
      buyPrice: _fieldValue(StockPruField.buyPrice, activeField, input, buyPrice),
      fees: _fieldValue(StockPruField.fees, activeField, input, fees),
      targetPru: targetPru,
      newQty: _format(newQty),
      newPru: _format(newPru),
      totalInvested: _format(totalInvested),
      pruVariationPercent: _format(variation),
      sharesToBuy: '0',
      capitalNeeded: '0',
      errorKey: errorKey,
    );
  }

  static StockPruValues _target({
    required String currentQty,
    required String currentPru,
    required String buyQty,
    required String buyPrice,
    required String fees,
    required String targetPru,
    required StockPruField activeField,
    required String input,
  }) {
    final qty = _parse(currentQty) ?? _zero;
    final pru = _parse(currentPru) ?? _zero;
    final price = _parse(buyPrice) ?? _zero;
    final target = _parse(targetPru) ?? _zero;
    final fee = _parse(fees) ?? _zero;

    Rational shares = _zero;
    Rational capital = _zero;
    String? errorKey;

    if (qty <= _zero) {
      errorKey = 'stockPruErrorInvalidQty';
    } else if (target == price) {
      errorKey = 'stockPruErrorTargetEqualsPrice';
    } else if (price >= pru && target < pru) {
      errorKey = 'stockPruErrorImpossibleTarget';
    } else if (price <= pru && target > pru) {
      errorKey = 'stockPruErrorImpossibleTarget';
    } else {
      final denominator = target - price;
      if (denominator == _zero) {
        errorKey = 'stockPruErrorTargetEqualsPrice';
      } else {
        shares = qty * ((pru - target) / denominator);
        if (shares < _zero) {
          errorKey = 'stockPruErrorImpossibleTarget';
          shares = _zero;
          capital = _zero;
        } else {
          capital = shares * price + fee;
        }
      }
    }

    return StockPruValues(
      currentQty: _fieldValue(StockPruField.currentQty, activeField, input, currentQty),
      currentPru: _fieldValue(StockPruField.currentPru, activeField, input, currentPru),
      buyQty: buyQty,
      buyPrice: _fieldValue(StockPruField.buyPrice, activeField, input, buyPrice),
      fees: _fieldValue(StockPruField.fees, activeField, input, fees),
      targetPru: _fieldValue(StockPruField.targetPru, activeField, input, targetPru),
      newQty: '0',
      newPru: '0',
      totalInvested: '0',
      pruVariationPercent: '0',
      sharesToBuy: errorKey == null ? _format(shares) : '0',
      capitalNeeded: errorKey == null ? _format(capital) : '0',
      errorKey: errorKey,
    );
  }

  static String _fieldValue(
    StockPruField field,
    StockPruField activeField,
    String input,
    String stored,
  ) {
    return field == activeField ? input : stored;
  }

  static Rational? _parse(String value) {
    final cleaned = value.toCleanMathString.trim();
    if (cleaned.isEmpty || cleaned == '-' || cleaned == '.' || cleaned == '-.') {
      return null;
    }
    try {
      return Rational.parse(cleaned);
    } catch (_) {
      return null;
    }
  }

  static String _format(Rational value) {
    final dec = value.toDecimal(scaleOnInfinitePrecision: 12);
    return dec.toString().formatRound(limit: 6);
  }
}
