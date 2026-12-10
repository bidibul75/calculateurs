// lib/navigation/menu_catalog.dart
import 'package:calculators/l10n/app_localizations.dart';
import 'package:calculators/navigation/app_routes.dart';
import 'package:flutter/material.dart';

enum ModuleSection {
  health,
  conversions,
  math,
  ipTools,
  finance,
  realEstate,
}

class ModuleMenuItem {
  final Icon? icon;
  final ModuleSection section;
  final String routeName;
  final String label;

  /// Optional nested group under a section (e.g. Bourse under Finances).
  final String? subSectionKey;

  const ModuleMenuItem({
    this.icon,
    required this.section,
    required this.routeName,
    required this.label,
    this.subSectionKey,
  });
}

List<ModuleMenuItem> buildModuleMenuCatalog(AppLocalizations l10n) {
  return [
    ModuleMenuItem(
      icon: Icon(Icons.scale),
      section: ModuleSection.health,
      routeName: AppRoutes.bmi,
      label: l10n.menuBmi,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.thermostat),
      section: ModuleSection.conversions,
      routeName: AppRoutes.temperature,
      label: l10n.menuTemperature,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.straighten),
      section: ModuleSection.conversions,
      routeName: AppRoutes.distance,
      label: l10n.menuDistance,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.monitor_weight_outlined),
      section: ModuleSection.conversions,
      routeName: AppRoutes.weight,
      label: l10n.menuWeight,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.water_drop_outlined),
      section: ModuleSection.conversions,
      routeName: AppRoutes.volume,
      label: l10n.menuVolume,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.square_foot),
      section: ModuleSection.conversions,
      routeName: AppRoutes.surface,
      label: l10n.menuSurface,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.speed),
      section: ModuleSection.conversions,
      routeName: AppRoutes.speed,
      label: l10n.menuSpeed,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.settings_ethernet),
      section: ModuleSection.ipTools,
      routeName: AppRoutes.ipv4Address,
      label: l10n.menuIpv4Address,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.settings_ethernet),
      section: ModuleSection.ipTools,
      routeName: AppRoutes.ipv4Supernet,
      label: l10n.menuIpv4Supernet,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.settings_ethernet),
      section: ModuleSection.ipTools,
      routeName: AppRoutes.ipv6Address,
      label: l10n.menuIpv6Address,
    ),
    ModuleMenuItem(
      icon: Icon(Icons.settings_ethernet),
      section: ModuleSection.ipTools,
      routeName: AppRoutes.ipv6Supernet,
      label: l10n.menuIpv6Supernet,
    ),
    ModuleMenuItem(
      icon: const Icon(Icons.functions),
      section: ModuleSection.math,
      routeName: AppRoutes.average,
      label: l10n.menuAverage,
    ),
    ModuleMenuItem(
      icon: const Icon(Icons.percent),
      section: ModuleSection.finance,
      routeName: AppRoutes.percentage,
      label: l10n.menuPercentage,
    ),
    ModuleMenuItem(
      icon: const Icon(Icons.show_chart),
      section: ModuleSection.finance,
      routeName: AppRoutes.stockPru,
      label: l10n.menuStockPru,
      subSectionKey: 'bourse',
    ),
  ];
}

String? subSectionTitle(String? key, AppLocalizations l10n) {
  return switch (key) {
    'bourse' => l10n.menuSubSectionBourse,
    _ => null,
  };
}

String sectionTitle(ModuleSection section, AppLocalizations l10n) {
  switch (section) {
    case ModuleSection.health:
      return l10n.menuSectionHealth;
    case ModuleSection.conversions:
      return l10n.menuSectionConversions;
    case ModuleSection.math:
      return l10n.menuSectionMath;
    case ModuleSection.ipTools:
      return l10n.menuSectionIpTools;
    case ModuleSection.finance:
      return l10n.menuSectionFinance;
    case ModuleSection.realEstate:
      return l10n.menuSectionRealEstate;
  }
}
