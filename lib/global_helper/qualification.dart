import 'package:easy_localization/easy_localization.dart';

/// Qualification options (ids are what the API stores), lowest -> highest.
const List<MapEntry<String, String>> kQualificationOptions = [
  MapEntry('no_education', 'No Education'),
  MapEntry('primary', 'Primary'),
  MapEntry('high_school', 'High School'),
  MapEntry('puc', 'PUC'),
  MapEntry('diploma', 'Diploma'),
  MapEntry('ug', 'Graduate (UG)'),
  MapEntry('pg', 'Post Graduate (PG)'),
];

/// Translated, human-readable label for a stored qualification id.
/// Unknown values are returned as they are.
String qualificationLabel(String value) {
  for (final q in kQualificationOptions) {
    if (q.key == value.trim().toLowerCase()) return q.value.tr();
  }
  return value;
}
