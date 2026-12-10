// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Calculator';

  @override
  String get basicHistoryCopy => 'Copy history';

  @override
  String get basicHistorySave => 'Save history';

  @override
  String get basicHistoryClear => 'Clear history';

  @override
  String get basicHistoryEmpty => 'History is empty.';

  @override
  String get basicHistoryCopied => 'History copied to clipboard.';

  @override
  String get basicHistoryExportUnsupported =>
      'File export is not available on this platform.';

  @override
  String get basicHistoryExportError => 'Unable to save history.';

  @override
  String basicHistoryExported(Object path) {
    return 'History saved to: $path';
  }

  @override
  String get menuThemes => 'Themes';

  @override
  String get menuWhoAmI => 'Who am I';

  @override
  String get menuDonate => 'Donate';

  @override
  String get close => 'Close';

  @override
  String get whoAmITitle => 'Who am I';

  @override
  String get whoAmIBody =>
      'My name is Walter Bianchi, I am a software developer with a passion for creating useful and beautiful applications.\n\nI built this calculator to provide a simple yet powerful tool for calculations.\n\nI hope you find it helpful!\n\nI\'m looking for a job, so if you like this project (written in Flutter) and want to work with me, don\'t hesitate to contact me!\n';

  @override
  String get whoAmILinkedIn => 'LinkedIn Profile';

  @override
  String get whoAmIDonateCta => 'Donations welcome!';

  @override
  String get donateTitle => 'Donate';

  @override
  String get donateIntro =>
      'Thank you for using this calculator!\n\nIf you find this app useful and want to support its development, you can make a donation:\n';

  @override
  String get donateViaPaypal => 'Donate via PayPal';

  @override
  String get donateOutro => 'Every contribution helps improve this app!';

  @override
  String get themeSettingsTitle => 'Theme Settings';

  @override
  String get themeBackgroundColor => 'Background Color:';

  @override
  String get themeBackgroundNeutral => 'Soft grey';

  @override
  String get themeBackgroundWallpaper => 'Wallpaper';

  @override
  String get themeBackgroundMetal => 'Brushed metal';

  @override
  String get themeDisplayTextColor => 'Display Text Color:';

  @override
  String get themeButtonGroupsColor => 'Button Groups Color:';

  @override
  String get themeButtonTextColor => 'Button Text Color:';

  @override
  String get colorWhite => 'White';

  @override
  String get colorDark => 'Dark';

  @override
  String get colorLightBlue => 'Light Blue';

  @override
  String get colorLightAmber => 'Light Amber';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorDarkGrey => 'Dark Grey';

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorTeal => 'Teal';

  @override
  String get colorLightGrey => 'Light Grey';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get photoCredit => 'Photo: Bady Abbas on Unsplash';

  @override
  String get menuSectionHealth => 'Health';

  @override
  String get menuSectionConversions => 'Conversions';

  @override
  String get menuSectionMath => 'Mathematics';

  @override
  String get menuSectionIpTools => 'IP Tools';

  @override
  String get menuSectionFinance => 'Finance';

  @override
  String get menuSectionRealEstate => 'Real Estate';

  @override
  String get bmiTitle => 'BMI Calculator';

  @override
  String get menuBmi => 'BMI Calculator';

  @override
  String get bmiPromptHeight => 'Height (m):';

  @override
  String get bmiPromptWeight => 'Weight (kg):';

  @override
  String get bmiPromptResult => 'BMI:';

  @override
  String get bmiActionEnter => 'Enter';

  @override
  String get bmiErrorInvalidHeight => 'Error: incorrect height';

  @override
  String get bmiErrorInvalidWeight => 'Error: incorrect weight';

  @override
  String get bmiErrorGeneric => 'Error';

  @override
  String get bmiCategoryUnderweight => 'Underweight';

  @override
  String get bmiCategoryNormal => 'Normal weight';

  @override
  String get bmiCategoryOverweight => 'Overweight';

  @override
  String get bmiCategoryObese => 'Obese';

  @override
  String get temperatureTitle => 'Temperature Converter';

  @override
  String get menuTemperature => 'Temperature Converter';

  @override
  String get temperatureLabelCelsius => 'Celsius';

  @override
  String get temperatureLabelFahrenheit => 'Fahrenheit';

  @override
  String get temperatureLabelKelvin => 'Kelvin';

  @override
  String get temperatureLabelRankine => 'Rankine';

  @override
  String get menuDistance => 'Distance Converter';

  @override
  String get distanceTitle => 'Distance Converter';

  @override
  String get distanceLabelMetric => 'Metric';

  @override
  String get distanceLabelImperial => 'Imperial';

  @override
  String get distanceLabelNautical => 'Nautical mile';

  @override
  String get distanceUnitKm => 'km';

  @override
  String get distanceUnitM => 'm';

  @override
  String get distanceUnitCm => 'cm';

  @override
  String get distanceUnitMm => 'mm';

  @override
  String get distanceUnitMi => 'mi';

  @override
  String get distanceUnitYd => 'yd';

  @override
  String get distanceUnitFt => 'ft';

  @override
  String get distanceUnitInch => 'inch';

  @override
  String get distanceUnitNmi => 'nmi';

  @override
  String get menuWeight => 'Weight Converter';

  @override
  String get weightTitle => 'Weight Converter';

  @override
  String get weightUnitKg => 'kg';

  @override
  String get weightUnitG => 'g';

  @override
  String get weightUnitLb => 'lb';

  @override
  String get weightUnitOz => 'oz';

  @override
  String get weightUnitSt => 'st';

  @override
  String get menuVolume => 'Volume Converter';

  @override
  String get volumeTitle => 'Volume Converter';

  @override
  String get volumeUnitL => 'L';

  @override
  String get volumeUnitMl => 'mL';

  @override
  String get volumeUnitGal => 'gal (US)';

  @override
  String get volumeUnitFlOz => 'fl oz (US)';

  @override
  String get volumeUnitM3 => 'm³';

  @override
  String get menuSurface => 'Surface Converter';

  @override
  String get surfaceTitle => 'Surface Converter';

  @override
  String get surfaceUnitM2 => 'm²';

  @override
  String get surfaceUnitCm2 => 'cm²';

  @override
  String get surfaceUnitHa => 'ha';

  @override
  String get surfaceUnitAcre => 'acre (int.)';

  @override
  String get surfaceUnitFt2 => 'ft²';

  @override
  String get menuSpeed => 'Speed Converter';

  @override
  String get speedTitle => 'Speed Converter';

  @override
  String get speedUnitKmh => 'km/h';

  @override
  String get speedUnitMs => 'm/s';

  @override
  String get speedUnitMph => 'mph (int.)';

  @override
  String get speedUnitKn => 'kn';

  @override
  String get speedUnitFts => 'ft/s';

  @override
  String get menuIpv4Address => 'IPv4 Address';

  @override
  String get menuIpv4Supernet => 'IPv4 Supernet';

  @override
  String get ipv4Title => 'IPv4 Address';

  @override
  String get ipv4InputLabel => 'IPv4 CIDR address';

  @override
  String get ipv4InputHint => 'Example: 192.168.1.34/24';

  @override
  String get ipv4ActionCalculate => 'Calculate';

  @override
  String get ipv4ActionClear => 'Clear';

  @override
  String get ipv4ResultCopy => 'Copy result';

  @override
  String get ipv4ResultSave => 'Save result';

  @override
  String get ipv4ResultCopied => 'Result copied to clipboard.';

  @override
  String get ipv4ResultExportUnsupported =>
      'File export is not available on this platform.';

  @override
  String get ipv4ResultExportError => 'Unable to save result.';

  @override
  String ipv4ResultExported(Object path) {
    return 'Result saved to: $path';
  }

  @override
  String get ipv4ErrorEmptyCidr => 'Please enter an IPv4 CIDR address.';

  @override
  String get ipv4ErrorInvalidCidr => 'Invalid IPv4 CIDR format.';

  @override
  String get ipv4ErrorGeneric => 'Unable to process this IPv4 CIDR.';

  @override
  String get ipv4InfoPrefix => 'Prefix';

  @override
  String get ipv4InfoClass => 'Class';

  @override
  String get ipv4InfoScope => 'Scope';

  @override
  String get ipv4InfoMask => 'Subnet mask';

  @override
  String get ipv4InfoWildcard => 'Wildcard mask';

  @override
  String get ipv4InfoNetwork => 'Network address';

  @override
  String get ipv4InfoBroadcast => 'Broadcast address';

  @override
  String get ipv4InfoFirstHost => 'First usable host';

  @override
  String get ipv4InfoLastHost => 'Last usable host';

  @override
  String get ipv4InfoTotalAddresses => 'Total addresses';

  @override
  String get ipv4InfoUsableHosts => 'Usable hosts';

  @override
  String get ipv4InfoNetworkBinary => 'Network (binary)';

  @override
  String get ipv4InfoBroadcastBinary => 'Broadcast (binary)';

  @override
  String get ipv4ScopePrivate => 'Private';

  @override
  String get ipv4ScopePublic => 'Public';

  @override
  String get ipv4ScopeLoopback => 'Loopback';

  @override
  String get ipv4ScopeLinkLocal => 'Link-local';

  @override
  String get ipv4ScopeMulticast => 'Multicast';

  @override
  String get ipv4ScopeReserved => 'Reserved/Experimental';

  @override
  String get ipv4SupernetTitle => 'IPv4 Supernet';

  @override
  String get ipv4SupernetInputLabel => 'IPv4 CIDR address';

  @override
  String get ipv4SupernetInputHint => 'Example: 192.168.1.0/24';

  @override
  String get ipv4SupernetActionAdd => 'Add';

  @override
  String get ipv4SupernetActionCalculate => 'Calculate supernet';

  @override
  String get ipv4SupernetActionReset => 'Reset';

  @override
  String get ipv4SupernetAddressesTitle => 'Addresses';

  @override
  String get ipv4SupernetResultTitle => 'Supernet result';

  @override
  String get ipv4SupernetResultValue => 'Covering supernet';

  @override
  String get ipv4SupernetRelationsTitle => 'Address relations';

  @override
  String get ipv4SupernetContiguousYes => 'All addresses are contiguous.';

  @override
  String get ipv4SupernetContiguousNo => 'Addresses are not all contiguous.';

  @override
  String get ipv4SupernetErrorEmptyAddress =>
      'Please enter an IPv4 CIDR address.';

  @override
  String get ipv4SupernetErrorInvalidCidr => 'Invalid IPv4 CIDR format.';

  @override
  String get ipv4SupernetErrorNeedTwo =>
      'Please add at least two IPv4 addresses.';

  @override
  String get ipv4SupernetErrorGeneric =>
      'Unable to compute supernet for this list.';

  @override
  String ipv4SupernetDuplicateMessage(Object address, int count) {
    return 'Duplicate removed: $address ($count entries)';
  }

  @override
  String get relationEqual => 'equal';

  @override
  String get relationOutside => 'outside';

  @override
  String get relationContiguous => 'contiguous';

  @override
  String get relationAInsideB => 'inside';

  @override
  String get relationBInsideA => 'B inside A';

  @override
  String get relationOverlap => 'overlap';

  @override
  String get relationIntersecting => 'intersecting';

  @override
  String relationUnknown(Object code) {
    return 'unknown ($code)';
  }

  @override
  String get menuIpv6Address => 'IPv6 Address';

  @override
  String get menuIpv6Supernet => 'IPv6 Supernet';

  @override
  String get ipv6Title => 'IPv6 Address';

  @override
  String get ipv6InputLabel => 'IPv6 CIDR address';

  @override
  String get ipv6InputHint => 'Example: 2001:db8::1/64';

  @override
  String get ipv6ActionCalculate => 'Calculate';

  @override
  String get ipv6ActionClear => 'Clear';

  @override
  String get ipv6ResultCopy => 'Copy result';

  @override
  String get ipv6ResultSave => 'Save result';

  @override
  String get ipv6ResultCopied => 'Result copied to clipboard.';

  @override
  String get ipv6ResultExportUnsupported =>
      'File export is not available on this platform.';

  @override
  String get ipv6ResultExportError => 'Unable to save result.';

  @override
  String ipv6ResultExported(Object path) {
    return 'Result saved to: $path';
  }

  @override
  String get ipv6ErrorEmptyAddress => 'Empty IPv6 address.';

  @override
  String get ipv6ErrorGeneric => 'Unable to process this IPv6 address.';

  @override
  String get ipv6InfoPrefix => 'Prefix';

  @override
  String get ipv6InfoType => 'Type';

  @override
  String get ipv6InfoExpandedAddress => 'Expanded address';

  @override
  String get ipv6InfoSimplifiedAddress => 'Simplified address';

  @override
  String get ipv6InfoNetwork => 'Network address';

  @override
  String get ipv6InfoSimplifiedNetwork => 'Simplified network address';

  @override
  String get ipv6InfoTotalAddresses => 'Total addresses';

  @override
  String get ipv6InfoNetworkBinary => 'Network (binary)';

  @override
  String get ipv6TypeUnknown => 'Unknown address.';

  @override
  String get ipv6SupernetTitle => 'IPv6 Supernet';

  @override
  String get ipv6SupernetInputLabel => 'IPv6 CIDR address';

  @override
  String get ipv6SupernetInputHint => 'Example: 2001:db8::/64';

  @override
  String get ipv6SupernetActionAdd => 'Add';

  @override
  String get ipv6SupernetActionCalculate => 'Calculate supernet';

  @override
  String get ipv6SupernetActionReset => 'Reset';

  @override
  String get ipv6SupernetAddressesTitle => 'Addresses';

  @override
  String get ipv6SupernetResultTitle => 'Supernet result';

  @override
  String get ipv6SupernetResultValue => 'Covering supernet';

  @override
  String get ipv6SupernetRelationsTitle => 'Address relations';

  @override
  String get ipv6SupernetContiguousYes => 'All addresses are contiguous.';

  @override
  String get ipv6SupernetContiguousNo => 'Addresses are not all contiguous.';

  @override
  String get ipv6SupernetErrorEmptyAddress => 'Please enter an IPv6 address.';

  @override
  String get ipv6SupernetErrorInvalidCidr => 'Invalid IPv6 CIDR format.';

  @override
  String get ipv6SupernetErrorNeedTwo =>
      'Please add at least two IPv6 addresses.';

  @override
  String get ipv6SupernetErrorGeneric =>
      'Unable to compute supernet for this list.';

  @override
  String ipv6SupernetDuplicateMessage(Object address, int count) {
    return 'Duplicate removed: $address ($count entries)';
  }

  @override
  String get ipv6TypeLoopback => 'Loopback address.';

  @override
  String get ipv6TypeLinkLocal =>
      'Link-Local address (communication on the same switch, non routable).';

  @override
  String get ipv6TypeGlobalUnicast =>
      'Global Unicast address (public address routable on Internet).';

  @override
  String get ipv6TypeUniqueLocal =>
      'Unique Local address (equivalent to IPv4 private addresses).';

  @override
  String get ipv6TypeMulticast => 'Multicast address.';

  @override
  String get ipv6TypeUnspecified => 'Unspecified address.';

  @override
  String get ipv6ErrorInvalidCidrFormat => 'Invalid IPv6 CIDR format.';

  @override
  String get ipv6ErrorInvalidSuffix => 'Invalid IPv6 suffix.';

  @override
  String get ipv6ErrorInvalidAddress => 'Invalid IPv6 address.';

  @override
  String get ipv6ErrorInvalidMacFormat => 'Invalid MAC address format.';

  @override
  String get averageTitle => 'Average calculator';

  @override
  String get menuAverage => 'Average';

  @override
  String get averageLabel => 'Average';

  @override
  String get averageCountLabel => 'Count';

  @override
  String get averageSumLabel => 'Sum';

  @override
  String get averageHistoryTitle => 'Entered numbers';

  @override
  String get averageHistoryEmpty => 'No number entered yet';

  @override
  String averageHistoryCount(int count) {
    return '$count values';
  }

  @override
  String get averageAdd => 'Add';

  @override
  String get averageUndo => 'Undo last';

  @override
  String get averageClearAll => 'Clear all';

  @override
  String get averageRemoveValue => 'Remove this number';

  @override
  String get averageInvalidNumber => 'Enter a valid number first';

  @override
  String get percentageTitle => 'Percentage calculator';

  @override
  String get menuPercentage => 'Percentage';

  @override
  String get percentageModeTax => 'Tax';

  @override
  String get percentageModeDiscount => 'Discount';

  @override
  String get percentageModeIncrease => 'Increase';

  @override
  String get percentageModeTip => 'Tip';

  @override
  String get percentageTaxNet => 'Price excl. tax';

  @override
  String get percentageTaxGross => 'Price incl. tax';

  @override
  String get percentageTaxRate => 'Tax rate';

  @override
  String get percentageTaxAmount => 'Tax amount';

  @override
  String get percentageOriginal => 'Original price';

  @override
  String get percentageFinal => 'Final price';

  @override
  String get percentageDiscountRate => 'Discount rate';

  @override
  String get percentageDiscountAmount => 'Discount amount';

  @override
  String get percentageIncreaseRate => 'Increase rate';

  @override
  String get percentageIncreaseAmount => 'Increase amount';

  @override
  String get percentageBill => 'Bill amount';

  @override
  String get percentageTipRate => 'Tip rate';

  @override
  String get percentageTipAmount => 'Tip amount';

  @override
  String get percentageTotal => 'Total with tip';

  @override
  String get menuSubSectionBourse => 'Stocks';

  @override
  String get menuStockPru => 'PRU & reinforcement';

  @override
  String get stockPruTitle => 'PRU calculator';

  @override
  String get stockPruModeClassic => 'New PRU';

  @override
  String get stockPruModeTarget => 'Target PRU';

  @override
  String get stockPruCurrentQty => 'Current shares';

  @override
  String get stockPruCurrentPru => 'Current PRU';

  @override
  String get stockPruBuyQty => 'Shares to buy';

  @override
  String get stockPruBuyPrice => 'Purchase price';

  @override
  String get stockPruFees => 'Brokerage fees';

  @override
  String get stockPruTargetPru => 'Target PRU';

  @override
  String get stockPruNewQty => 'New share count';

  @override
  String get stockPruNewPru => 'New PRU';

  @override
  String get stockPruTotalInvested => 'Total invested';

  @override
  String get stockPruVariation => 'PRU change';

  @override
  String get stockPruSharesToBuy => 'Shares to buy';

  @override
  String get stockPruCapitalNeeded => 'Capital needed';

  @override
  String get stockPruErrorInvalidQty => 'Enter a valid number of shares.';

  @override
  String get stockPruErrorImpossibleTarget =>
      'This target PRU cannot be reached with the given market price.';

  @override
  String get stockPruErrorTargetEqualsPrice =>
      'Target PRU must differ from the market price.';
}
