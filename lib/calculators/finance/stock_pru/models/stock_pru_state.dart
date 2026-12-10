/// Calculation modes for the stock average-cost (PRU) calculator.
enum StockPruMode {
  /// Recompute PRU after a new purchase (renforcement).
  classic,

  /// How many shares to buy to reach a target PRU.
  target,
}

/// Editable input fields shared across modes.
enum StockPruField {
  currentQty,
  currentPru,
  buyQty,
  buyPrice,
  fees,
  targetPru,
}

class StockPruState {
  final StockPruMode mode;
  final StockPruField activeField;
  final String currentInput;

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

  const StockPruState({
    required this.mode,
    required this.activeField,
    required this.currentInput,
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

  factory StockPruState.initial({StockPruMode mode = StockPruMode.classic}) {
    return StockPruState(
      mode: mode,
      activeField: StockPruField.currentQty,
      currentInput: '0',
      currentQty: '0',
      currentPru: '0',
      buyQty: '0',
      buyPrice: '0',
      fees: '0',
      targetPru: '0',
      newQty: '0',
      newPru: '0',
      totalInvested: '0',
      pruVariationPercent: '0',
      sharesToBuy: '0',
      capitalNeeded: '0',
    );
  }

  StockPruState copyWith({
    StockPruMode? mode,
    StockPruField? activeField,
    String? currentInput,
    String? currentQty,
    String? currentPru,
    String? buyQty,
    String? buyPrice,
    String? fees,
    String? targetPru,
    String? newQty,
    String? newPru,
    String? totalInvested,
    String? pruVariationPercent,
    String? sharesToBuy,
    String? capitalNeeded,
    String? errorKey,
    bool clearError = false,
  }) {
    return StockPruState(
      mode: mode ?? this.mode,
      activeField: activeField ?? this.activeField,
      currentInput: currentInput ?? this.currentInput,
      currentQty: currentQty ?? this.currentQty,
      currentPru: currentPru ?? this.currentPru,
      buyQty: buyQty ?? this.buyQty,
      buyPrice: buyPrice ?? this.buyPrice,
      fees: fees ?? this.fees,
      targetPru: targetPru ?? this.targetPru,
      newQty: newQty ?? this.newQty,
      newPru: newPru ?? this.newPru,
      totalInvested: totalInvested ?? this.totalInvested,
      pruVariationPercent: pruVariationPercent ?? this.pruVariationPercent,
      sharesToBuy: sharesToBuy ?? this.sharesToBuy,
      capitalNeeded: capitalNeeded ?? this.capitalNeeded,
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
    );
  }
}
