String firstNameOf(String? fullName) {
  final trimmed = fullName?.trim() ?? '';
  if (trimmed.isEmpty) return '';
  final first = trimmed.split(RegExp(r'\s+')).first.toLowerCase();
  return first[0].toUpperCase() + first.substring(1);
}
String titleCaseName(String name) {
  return name
      .trim()
      .split(RegExp(r'\s+'))
      .map(
        (w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1).toLowerCase(),
      )
      .join(' ');
}