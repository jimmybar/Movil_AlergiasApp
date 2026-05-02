// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Allergies App';

  @override
  String get homeTitle => 'Home';

  @override
  String get profileTitle => 'My Profile';

  @override
  String get scannerTitle => 'Scanner';

  @override
  String get historyTitle => 'History';

  @override
  String get recommendationsTitle => 'Recommendations';

  @override
  String get allergiesSelection => 'Select your allergies';

  @override
  String get save => 'Save';

  @override
  String get savedSuccessfully => 'Saved successfully';

  @override
  String get scanIngredients => 'Scan Ingredients';

  @override
  String get safeProduct => 'Safe Product';

  @override
  String get unsafeProduct => 'Danger! Contains allergens';

  @override
  String get historyEmpty => 'History is empty';

  @override
  String get dairy => 'Dairy';

  @override
  String get peanuts => 'Peanuts';

  @override
  String get gluten => 'Gluten';

  @override
  String get soy => 'Soy';

  @override
  String get eggs => 'Eggs';

  @override
  String get shellfish => 'Shellfish';

  @override
  String get nuts => 'Tree Nuts';

  @override
  String get language => 'Language';

  @override
  String get spanish => 'Spanish';

  @override
  String get english => 'English';

  @override
  String get takePicture => 'Take picture';
}
