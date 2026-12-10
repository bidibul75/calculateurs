import 'dart:async';

import 'package:calculators/l10n/app_localizations.dart';
import 'package:calculators/shared/services/history_export_service.dart';
import 'package:calculators/shared/theme/theme_manager.dart' as shared_theme;
import 'package:calculators/shared/widgets/menu_drawer.dart';
import 'package:calculators/shared/widgets/photo_credit_link.dart';
import 'package:calculators/shared/widgets/raised_calculator_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import '../../../../utils/i18n/local_number_symbols.dart';
import '../controllers/stock_pru_controller.dart';
import '../models/stock_pru_state.dart';

class StockPruScreen extends StatefulWidget {
  const StockPruScreen({super.key});

  @override
  State<StockPruScreen> createState() => _StockPruScreenState();
}

class _StockPruScreenState extends State<StockPruScreen> {
  static const Key _copyButtonKey = ValueKey<String>('stock_pru.copy');
  static const Key _saveButtonKey = ValueKey<String>('stock_pru.save');

  final StockPruController _controller = StockPruController();
  final shared_theme.ThemeManager _themeManager =
      GetIt.I<shared_theme.ThemeManager>();
  final symbols = GetIt.I<LocalNumberSymbols>();
  final FocusNode _keyboardFocusNode = FocusNode(
    debugLabel: 'stock_pru_keyboard_focus',
  );
  final ScrollController _scrollController = ScrollController();
  bool _canScrollUp = false;
  bool _canScrollDown = false;
  bool _isRestored = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateUI);
    _themeManager.addListener(_updateUI);
    _scrollController.addListener(_updateScrollIndicators);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _keyboardFocusNode.requestFocus();
        _updateScrollIndicators();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isRestored) {
      _isRestored = true;
      unawaited(_controller.restorePersistedState());
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_updateUI);
    _themeManager.removeListener(_updateUI);
    _scrollController
      ..removeListener(_updateScrollIndicators)
      ..dispose();
    _keyboardFocusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _updateUI() {
    setState(() {});
  }

  void _updateScrollIndicators() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions) return;

    final canScrollUp = position.pixels > 1;
    final canScrollDown = position.pixels < position.maxScrollExtent - 1;
    if (canScrollUp == _canScrollUp && canScrollDown == _canScrollDown) return;

    setState(() {
      _canScrollUp = canScrollUp;
      _canScrollDown = canScrollDown;
    });
  }

  void _scrollToIndicatorDirection() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final target = _canScrollDown ? position.maxScrollExtent : 0.0;
    unawaited(
      _scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      ),
    );
  }

  void _requestKeyboardFocus() {
    if (!_keyboardFocusNode.hasFocus) {
      _keyboardFocusNode.requestFocus();
    }
  }

  Color _getButtonColor(String label) {
    if (label == 'C' || label == '⌫') return Colors.redAccent;
    return _themeManager.buttonGroupColor;
  }

  String _modeLabel(AppLocalizations l10n, StockPruMode mode) {
    return switch (mode) {
      StockPruMode.classic => l10n.stockPruModeClassic,
      StockPruMode.target => l10n.stockPruModeTarget,
    };
  }

  List<StockPruField> _inputFieldsForMode(StockPruMode mode) {
    return switch (mode) {
      StockPruMode.classic => [
        StockPruField.currentQty,
        StockPruField.currentPru,
        StockPruField.buyQty,
        StockPruField.buyPrice,
        StockPruField.fees,
      ],
      StockPruMode.target => [
        StockPruField.currentQty,
        StockPruField.currentPru,
        StockPruField.buyPrice,
        StockPruField.targetPru,
        StockPruField.fees,
      ],
    };
  }

  String _fieldLabel(AppLocalizations l10n, StockPruField field) {
    return switch (field) {
      StockPruField.currentQty => l10n.stockPruCurrentQty,
      StockPruField.currentPru => l10n.stockPruCurrentPru,
      StockPruField.buyQty => l10n.stockPruBuyQty,
      StockPruField.buyPrice => l10n.stockPruBuyPrice,
      StockPruField.fees => l10n.stockPruFees,
      StockPruField.targetPru => l10n.stockPruTargetPru,
    };
  }

  String _fieldValue(StockPruField field) {
    final state = _controller.state;
    return switch (field) {
      StockPruField.currentQty => state.currentQty,
      StockPruField.currentPru => state.currentPru,
      StockPruField.buyQty => state.buyQty,
      StockPruField.buyPrice => state.buyPrice,
      StockPruField.fees => state.fees,
      StockPruField.targetPru => state.targetPru,
    };
  }

  String? _errorMessage(AppLocalizations l10n) {
    return switch (_controller.state.errorKey) {
      'stockPruErrorInvalidQty' => l10n.stockPruErrorInvalidQty,
      'stockPruErrorImpossibleTarget' => l10n.stockPruErrorImpossibleTarget,
      'stockPruErrorTargetEqualsPrice' => l10n.stockPruErrorTargetEqualsPrice,
      _ => null,
    };
  }

  String _buildReport(AppLocalizations l10n) {
    final state = _controller.state;
    final lines = <String>[l10n.stockPruTitle, _modeLabel(l10n, state.mode)];

    for (final field in _inputFieldsForMode(state.mode)) {
      lines.add('${_fieldLabel(l10n, field)}: ${_fieldValue(field)}');
    }

    final error = _errorMessage(l10n);
    if (error != null) {
      lines.add(error);
    } else if (state.mode == StockPruMode.classic) {
      lines
        ..add('${l10n.stockPruNewQty}: ${state.newQty}')
        ..add('${l10n.stockPruNewPru}: ${state.newPru}')
        ..add('${l10n.stockPruTotalInvested}: ${state.totalInvested}')
        ..add('${l10n.stockPruVariation}: ${state.pruVariationPercent} %');
    } else {
      lines
        ..add('${l10n.stockPruSharesToBuy}: ${state.sharesToBuy}')
        ..add('${l10n.stockPruCapitalNeeded}: ${state.capitalNeeded}');
    }

    return lines.join('\n');
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _copyToClipboard(AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: _buildReport(l10n)));
    _showSnackBar(l10n.basicHistoryCopied);
  }

  Future<void> _saveToFile(AppLocalizations l10n) async {
    final content = _buildReport(l10n);
    if (!isHistoryFileExportSupported) {
      _showSnackBar(l10n.basicHistoryExportUnsupported);
      return;
    }
    try {
      final filePath = await exportHistoryToTextFile(content);
      if (filePath == null || filePath.isEmpty) {
        _showSnackBar(l10n.basicHistoryExportError);
        return;
      }
      _showSnackBar(l10n.basicHistoryExported(filePath));
    } catch (_) {
      _showSnackBar(l10n.basicHistoryExportError);
    }
  }

  Widget _buildModeChip(AppLocalizations l10n, StockPruMode mode) {
    final bool selected = _controller.state.mode == mode;
    return FilterChip(
      label: Text(_modeLabel(l10n, mode)),
      selected: selected,
      onSelected: (_) {
        _controller.onModeSelected(mode);
        _requestKeyboardFocus();
      },
      selectedColor: _themeManager.buttonGroupColor.withAlpha(180),
      checkmarkColor: _themeManager.buttonTextColor,
      labelStyle: TextStyle(
        color: selected
            ? _themeManager.buttonTextColor
            : _themeManager.displayTextColor,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: Colors.white.withAlpha(160),
      side: BorderSide(
        color: selected
            ? _themeManager.buttonGroupColor
            : Colors.grey.withAlpha(100),
      ),
    );
  }

  Widget _buildFieldCard(AppLocalizations l10n, StockPruField field) {
    final bool isPhone = MediaQuery.sizeOf(context).width < 600;
    final bool isActive = _controller.state.activeField == field;
    final Color borderColor = isActive
        ? _themeManager.buttonGroupColor
        : Colors.grey.withAlpha(100);
    final Color backgroundColor = isActive
        ? Colors.white.withAlpha(210)
        : Colors.white.withAlpha(150);
    final double titleFontSize = isPhone ? 12.5 : 14.5;
    final double valueFontSize = isPhone
        ? (isActive ? 20 : 18)
        : (isActive ? 26 : 22);
    final EdgeInsets cardPadding = isPhone
        ? const EdgeInsets.symmetric(horizontal: 10, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 10);
    final double cardMinHeight = isPhone ? 48 : 58;
    final String value = isActive
        ? _controller.state.currentInput
        : _fieldValue(field);

    return InkWell(
      onTap: () {
        _controller.onFieldSelected(field);
        _requestKeyboardFocus();
      },
      borderRadius: BorderRadius.circular(10),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: cardMinHeight),
        child: Container(
          width: double.infinity,
          padding: cardPadding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor, width: isActive ? 2.4 : 1.4),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  _fieldLabel(l10n, field),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _themeManager.displayTextColor.withAlpha(190),
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isActive
                        ? _themeManager.displayTextColor
                        : _themeManager.displayTextColor.withAlpha(230),
                    fontSize: valueFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(String label, String value, {String suffix = ''}) {
    final bool isPhone = MediaQuery.sizeOf(context).width < 600;
    final double titleFontSize = isPhone ? 12.5 : 14.5;
    final double valueFontSize = isPhone ? 18 : 22;
    final EdgeInsets cardPadding = isPhone
        ? const EdgeInsets.symmetric(horizontal: 10, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 10);

    return Container(
      width: double.infinity,
      padding: cardPadding,
      decoration: BoxDecoration(
        color: _themeManager.buttonGroupColor.withAlpha(40),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _themeManager.buttonGroupColor.withAlpha(120),
          width: 1.4,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _themeManager.displayTextColor.withAlpha(190),
                fontSize: titleFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Flexible(
            child: Text(
              '$value$suffix',
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _themeManager.displayTextColor,
                fontSize: valueFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }

    final LogicalKeyboardKey key = event.logicalKey;
    final String keyLabel = key.keyLabel;

    if (key == LogicalKeyboardKey.backspace) {
      _controller.onButtonPressed('⌫');
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.escape || key == LogicalKeyboardKey.delete) {
      _controller.onButtonPressed('C');
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.numpadDecimal) {
      _controller.onButtonPressed(symbols.decimalSep);
      return KeyEventResult.handled;
    }

    if (RegExp(r'^[0-9]$').hasMatch(keyLabel)) {
      _controller.onButtonPressed(keyLabel);
      return KeyEventResult.handled;
    }

    if (keyLabel == '.' || keyLabel == ',') {
      _controller.onButtonPressed(symbols.decimalSep);
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  Widget _buildButton(String label) {
    final bool isPhone = MediaQuery.sizeOf(context).width < 600;
    final EdgeInsets buttonPadding = isPhone
        ? const EdgeInsets.symmetric(horizontal: 1.5, vertical: 1.0)
        : const EdgeInsets.all(6.0);
    final EdgeInsets contentPadding = isPhone
        ? const EdgeInsets.symmetric(horizontal: 6, vertical: 4)
        : const EdgeInsets.all(12);
    final double fontSize = isPhone ? 18 : 26;

    final Color buttonColor = _getButtonColor(label);
    return Expanded(
      child: Padding(
        padding: buttonPadding,
        child: RaisedCalculatorButton(
          label: label,
          themeManager: _themeManager,
          backgroundColor: buttonColor,
          borderRadius: 10,
          fontSize: fontSize,
          padding: contentPadding,
          onPressed: () {
            _controller.onButtonPressed(label);
            _requestKeyboardFocus();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = _controller.state;
    final mediaSize = MediaQuery.sizeOf(context);
    final double bottomInset = MediaQuery.paddingOf(context).bottom;
    final bool isDesktopLike = mediaSize.width >= 768;
    final bool isPhone = mediaSize.width < 600;
    final double keyboardBottomPadding = isPhone
        ? (bottomInset + 28.0).clamp(28.0, 56.0).toDouble()
        : 50.0;
    final double keyboardHeight =
        (mediaSize.height * (isDesktopLike ? 0.34 : (isPhone ? 0.34 : 0.48)))
            .clamp(
              isDesktopLike ? 240.0 : (isPhone ? 200.0 : 280.0),
              isDesktopLike ? 400.0 : 520.0,
            )
            .toDouble();
    final error = _errorMessage(l10n);

    return Focus(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Container(
        decoration: _themeManager.backgroundDecoration,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text(l10n.stockPruTitle),
            backgroundColor: Colors.white.withAlpha(150),
            foregroundColor: Colors.grey[150],
            iconTheme: IconThemeData(color: Colors.grey[150]),
            elevation: 0,
            leading: MenuDrawer(themeManager: _themeManager),
          ),
          body: Stack(
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: SizedBox.expand(
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            color: Colors.white.withAlpha(150),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                WidgetsBinding.instance.addPostFrameCallback((
                                  _,
                                ) {
                                  if (mounted) _updateScrollIndicators();
                                });
                                return Stack(
                                  children: [
                                    SingleChildScrollView(
                                      controller: _scrollController,
                                      padding: EdgeInsets.fromLTRB(
                                        isPhone ? 16 : 24,
                                        isPhone ? 16 : 28,
                                        isPhone ? 16 : 24,
                                        isPhone ? 8 : 12,
                                      ),
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          minHeight: constraints.maxHeight - 20,
                                        ),
                                        child: Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    IconButton(
                                                      key: _copyButtonKey,
                                                      onPressed: () =>
                                                          unawaited(
                                                            _copyToClipboard(
                                                              l10n,
                                                            ),
                                                          ),
                                                      tooltip:
                                                          l10n.basicHistoryCopy,
                                                      icon: const Icon(
                                                        Icons
                                                            .content_copy_outlined,
                                                      ),
                                                      color: _themeManager
                                                          .displayTextColor,
                                                    ),
                                                    IconButton(
                                                      key: _saveButtonKey,
                                                      onPressed: () =>
                                                          unawaited(
                                                            _saveToFile(l10n),
                                                          ),
                                                      tooltip:
                                                          l10n.basicHistorySave,
                                                      icon: const Icon(
                                                        Icons.save_alt_outlined,
                                                      ),
                                                      color: _themeManager
                                                          .displayTextColor,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Wrap(
                                                spacing: 8,
                                                runSpacing: 8,
                                                children: [
                                                  for (final mode
                                                      in StockPruMode.values)
                                                    _buildModeChip(l10n, mode),
                                                ],
                                              ),
                                              SizedBox(
                                                height: isPhone ? 12 : 16,
                                              ),
                                              for (final field
                                                  in _inputFieldsForMode(
                                                    state.mode,
                                                  )) ...[
                                                _buildFieldCard(l10n, field),
                                                SizedBox(
                                                  height: isPhone ? 8 : 12,
                                                ),
                                              ],
                                              if (error != null)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    bottom: isPhone ? 8 : 12,
                                                  ),
                                                  child: Text(
                                                    error,
                                                    style: const TextStyle(
                                                      color: Colors.redAccent,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                )
                                              else if (state.mode ==
                                                  StockPruMode.classic) ...[
                                                _buildResultCard(
                                                  l10n.stockPruNewQty,
                                                  state.newQty,
                                                ),
                                                SizedBox(
                                                  height: isPhone ? 8 : 12,
                                                ),
                                                _buildResultCard(
                                                  l10n.stockPruNewPru,
                                                  state.newPru,
                                                ),
                                                SizedBox(
                                                  height: isPhone ? 8 : 12,
                                                ),
                                                _buildResultCard(
                                                  l10n.stockPruTotalInvested,
                                                  state.totalInvested,
                                                ),
                                                SizedBox(
                                                  height: isPhone ? 8 : 12,
                                                ),
                                                _buildResultCard(
                                                  l10n.stockPruVariation,
                                                  state.pruVariationPercent,
                                                  suffix: ' %',
                                                ),
                                              ] else ...[
                                                _buildResultCard(
                                                  l10n.stockPruSharesToBuy,
                                                  state.sharesToBuy,
                                                ),
                                                SizedBox(
                                                  height: isPhone ? 8 : 12,
                                                ),
                                                _buildResultCard(
                                                  l10n.stockPruCapitalNeeded,
                                                  state.capitalNeeded,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (_canScrollDown || _canScrollUp)
                                      Positioned(
                                        right: 2,
                                        bottom: 4,
                                        child: IconButton(
                                          onPressed:
                                              _scrollToIndicatorDirection,
                                          icon: Icon(
                                            _canScrollDown
                                                ? Icons.keyboard_arrow_down
                                                : Icons.keyboard_arrow_up,
                                          ),
                                          color: _themeManager.displayTextColor,
                                          style: IconButton.styleFrom(
                                            backgroundColor: Colors.white
                                                .withAlpha(220),
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            8,
                            isPhone ? 2 : 5,
                            8,
                            keyboardBottomPadding,
                          ),
                          child: SizedBox(
                            height: keyboardHeight,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: SizedBox.expand(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              _buildButton('C'),
                                              _buildButton('⌫'),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              _buildButton('7'),
                                              _buildButton('8'),
                                              _buildButton('9'),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              _buildButton('4'),
                                              _buildButton('5'),
                                              _buildButton('6'),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              _buildButton('1'),
                                              _buildButton('2'),
                                              _buildButton('3'),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              _buildButton('0'),
                                              _buildButton(symbols.decimalSep),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_themeManager.isUnsplashBackgroundActive)
                const Positioned(
                  bottom: 16,
                  right: 16,
                  child: PhotoCreditLink(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
