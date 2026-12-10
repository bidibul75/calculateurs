import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../utils/i18n/local_number_symbols.dart';
import 'package:calculators/utils/extensions/string_extensions.dart';
import '../models/stock_pru_state.dart';
import '../services/stock_pru_logic.dart';

/// Controller handling keypad input, linked PRU recalculation and persistence.
class StockPruController extends ChangeNotifier {
  static const String _stateKey = 'finance.stock_pru.state.v2';
  static const String _legacyStateKey = 'finance.stock_pru.state.v1';

  StockPruController() : _state = StockPruState.initial() {
    _decimalSeparator = GetIt.I<LocalNumberSymbols>().decimalSep;
  }

  StockPruState _state;
  late final String _decimalSeparator;
  bool _hasRestoredState = false;

  StockPruState get state => _state;

  Future<void> restorePersistedState() async {
    if (_hasRestoredState) return;

    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getString(_stateKey) ?? prefs.getString(_legacyStateKey);
    _hasRestoredState = true;

    if (encoded == null || encoded.isEmpty) {
      return;
    }

    final segments = encoded.split('\u001f');
    // v2: 9 segments without marketPrice; v1: 10 with marketPrice at index 8.
    if (segments.length != 9 && segments.length != 10) {
      return;
    }

    final mode = _deserializeMode(segments[0]);
    final isLegacy = segments.length == 10;
    final activeFieldRaw = segments[1];
    final currentInput = segments[2].isEmpty ? '0' : segments[2];

    var buyPrice = _nonEmpty(segments[6]);
    final fees = _nonEmpty(segments[7]);
    final targetPru = _nonEmpty(isLegacy ? segments[9] : segments[8]);

    // Migrate former "market price" into shared buyPrice when needed.
    if (isLegacy) {
      final legacyMarket = _nonEmpty(segments[8]);
      if (_isZeroLike(buyPrice) && !_isZeroLike(legacyMarket)) {
        buyPrice = legacyMarket;
      }
    }

    var activeField = _deserializeField(activeFieldRaw, mode);
    var resolvedInput = currentInput;
    if (activeFieldRaw == 'marketPrice') {
      activeField = StockPruField.buyPrice;
      resolvedInput = buyPrice;
    }

    _state = StockPruState.initial(mode: mode).copyWith(
      activeField: activeField,
      currentInput: resolvedInput,
      currentQty: _nonEmpty(segments[3]),
      currentPru: _nonEmpty(segments[4]),
      buyQty: _nonEmpty(segments[5]),
      buyPrice: buyPrice,
      fees: fees,
      targetPru: targetPru,
    );

    _recalculateFromCurrentInput(persist: false);
    unawaited(_persistState());
  }

  void onModeSelected(StockPruMode mode) {
    if (_state.mode == mode) return;

    final nextField = StockPruField.currentQty;
    final nextInput = _valueForField(nextField);
    _state = _state.copyWith(
      mode: mode,
      activeField: nextField,
      currentInput: nextInput,
    );
    _recalculateFromCurrentInput();
  }

  String _valueForField(StockPruField field) {
    return switch (field) {
      StockPruField.currentQty => _state.currentQty,
      StockPruField.currentPru => _state.currentPru,
      StockPruField.buyQty => _state.buyQty,
      StockPruField.buyPrice => _state.buyPrice,
      StockPruField.fees => _state.fees,
      StockPruField.targetPru => _state.targetPru,
    };
  }

  void onFieldSelected(StockPruField field) {
    _state = _state.copyWith(activeField: field, currentInput: _valueForField(field));
    notifyListeners();
    unawaited(_persistState());
  }

  void onButtonPressed(String label) {
    switch (label) {
      case 'C':
        _clearInput();
        return;
      case '⌫':
        _backspace();
        return;
      default:
        _appendToInput(label);
    }
  }

  void _clearInput() {
    _state = _state.copyWith(currentInput: '0');
    _recalculateFromCurrentInput();
  }

  void _backspace() {
    final current = _state.currentInput;
    if (current.length <= 1) {
      _state = _state.copyWith(currentInput: '0');
    } else {
      _state = _state.copyWith(currentInput: current.substring(0, current.length - 1));
    }
    _recalculateFromCurrentInput();
  }

  void _appendToInput(String char) {
    final current = _state.currentInput;
    final String nextInput = current.realTimeL10n(char, _decimalSeparator);
    _state = _state.copyWith(currentInput: nextInput);
    _recalculateFromCurrentInput();
  }

  void _recalculateFromCurrentInput({bool persist = true}) {
    final values = StockPruLogic.convert(
      input: _state.currentInput,
      activeField: _state.activeField,
      mode: _state.mode,
      currentQty: _state.currentQty,
      currentPru: _state.currentPru,
      buyQty: _state.buyQty,
      buyPrice: _state.buyPrice,
      fees: _state.fees,
      targetPru: _state.targetPru,
    );
    _state = _state.copyWith(
      currentQty: values.currentQty,
      currentPru: values.currentPru,
      buyQty: values.buyQty,
      buyPrice: values.buyPrice,
      fees: values.fees,
      targetPru: values.targetPru,
      newQty: values.newQty,
      newPru: values.newPru,
      totalInvested: values.totalInvested,
      pruVariationPercent: values.pruVariationPercent,
      sharesToBuy: values.sharesToBuy,
      capitalNeeded: values.capitalNeeded,
      errorKey: values.errorKey,
      clearError: values.errorKey == null,
    );
    notifyListeners();
    if (persist) {
      unawaited(_persistState());
    }
  }

  Future<void> _persistState() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = [
      _serializeMode(_state.mode),
      _serializeField(_state.activeField),
      _state.currentInput,
      _state.currentQty,
      _state.currentPru,
      _state.buyQty,
      _state.buyPrice,
      _state.fees,
      _state.targetPru,
    ].join('\u001f');
    await prefs.setString(_stateKey, encoded);
  }

  static String _nonEmpty(String value) => value.isEmpty ? '0' : value;

  static bool _isZeroLike(String value) {
    final cleaned = value.trim();
    return cleaned.isEmpty || cleaned == '0' || cleaned == '0.0' || cleaned == '0,0';
  }

  static String _serializeMode(StockPruMode mode) {
    return switch (mode) {
      StockPruMode.classic => 'classic',
      StockPruMode.target => 'target',
    };
  }

  static StockPruMode _deserializeMode(String raw) {
    return switch (raw) {
      'target' => StockPruMode.target,
      _ => StockPruMode.classic,
    };
  }

  static String _serializeField(StockPruField field) {
    return switch (field) {
      StockPruField.currentQty => 'currentQty',
      StockPruField.currentPru => 'currentPru',
      StockPruField.buyQty => 'buyQty',
      StockPruField.buyPrice => 'buyPrice',
      StockPruField.fees => 'fees',
      StockPruField.targetPru => 'targetPru',
    };
  }

  static StockPruField _deserializeField(String raw, StockPruMode mode) {
    final field = switch (raw) {
      'currentPru' => StockPruField.currentPru,
      'buyQty' => StockPruField.buyQty,
      'buyPrice' => StockPruField.buyPrice,
      'fees' => StockPruField.fees,
      'marketPrice' => StockPruField.buyPrice,
      'targetPru' => StockPruField.targetPru,
      _ => StockPruField.currentQty,
    };

    return _isFieldAllowed(field, mode) ? field : StockPruField.currentQty;
  }

  static bool _isFieldAllowed(StockPruField field, StockPruMode mode) {
    final allowed = switch (mode) {
      StockPruMode.classic => {
          StockPruField.currentQty,
          StockPruField.currentPru,
          StockPruField.buyQty,
          StockPruField.buyPrice,
          StockPruField.fees,
        },
      StockPruMode.target => {
          StockPruField.currentQty,
          StockPruField.currentPru,
          StockPruField.buyPrice,
          StockPruField.targetPru,
          StockPruField.fees,
        },
    };
    return allowed.contains(field);
  }
}
