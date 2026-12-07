class IconData {
  const IconData(this.codePoint, {this.fontFamily, this.matchTextDirection = false});

  final int codePoint;
  final String? fontFamily;
  final bool matchTextDirection;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! IconData) return false;
    return other.codePoint == codePoint && other.fontFamily == fontFamily;
  }

  @override
  int get hashCode => Object.hash(codePoint, fontFamily);

  @override
  String toString() {
    final hex = 'U+${codePoint.toRadixString(16).toUpperCase()}';
    if (fontFamily != null) {
      return 'IconData($hex, fontFamily: $fontFamily)';
    }
    return 'IconData($hex)';
  }
}

class Icons {
  Icons._();

  static const IconData apps = IconData(0xe5c3, fontFamily: 'MaterialIcons');
  static const IconData badge = IconData(0xe332, fontFamily: 'MaterialIcons');
  static const IconData call = IconData(0xe0b0, fontFamily: 'MaterialIcons');
  static const IconData dashboard = IconData(0xe871, fontFamily: 'MaterialIcons');
  static const IconData email = IconData(0xe0be, fontFamily: 'MaterialIcons');
  static const IconData locationOn = IconData(0xe0c8, fontFamily: 'MaterialIcons');
  static const IconData school = IconData(0xe80c, fontFamily: 'MaterialIcons');
  static const IconData storefront = IconData(0xe59a, fontFamily: 'MaterialIcons');
  static const IconData videoCall = IconData(0xe072, fontFamily: 'MaterialIcons');

  static const Map<String, IconData> byName = {
    'apps': apps,
    'badge': badge,
    'call': call,
    'dashboard': dashboard,
    'email': email,
    'location_on': locationOn,
    'locationOn': locationOn,
    'school': school,
    'storefront': storefront,
    'video_call': videoCall,
    'videoCall': videoCall,
  };
}

IconData iconFromJson(Object? value) {
  if (value is IconData) return value;
  if (value is int) return IconData(value, fontFamily: 'MaterialIcons');
  if (value is String) {
    final known = Icons.byName[value];
    if (known != null) return known;
    final code =
        int.tryParse(value.replaceFirst(RegExp(r'^(0x|U\+)'), ''), radix: 16) ??
            int.tryParse(value);
    if (code != null) return IconData(code, fontFamily: 'MaterialIcons');
  }
  return const IconData(0, fontFamily: 'MaterialIcons');
}
