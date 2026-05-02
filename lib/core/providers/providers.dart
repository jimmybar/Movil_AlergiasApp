import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/profile/domain/allergy_model.dart';
import '../../features/scanner/domain/scan_history_model.dart';
import '../storage/hive_storage.dart';

// Locale Provider
final localeProvider = NotifierProvider<LocaleNotifier, String>(() {
  return LocaleNotifier();
});

class LocaleNotifier extends Notifier<String> {
  @override
  String build() {
    return 'es';
  }

  void setLocale(String locale) {
    state = locale;
  }
}

// Allergies Provider
final allergiesProvider = NotifierProvider<AllergiesNotifier, List<AllergyType>>(() {
  return AllergiesNotifier();
});

class AllergiesNotifier extends Notifier<List<AllergyType>> {
  @override
  List<AllergyType> build() {
    return _loadFromHive();
  }

  List<AllergyType> _loadFromHive() {
    final box = HiveStorage.getAllergiesBox();
    return box.values.toList();
  }

  void toggleAllergy(AllergyType allergy) {
    final box = HiveStorage.getAllergiesBox();
    if (state.contains(allergy)) {
      state = state.where((a) => a != allergy).toList();
      // Find the key to delete
      final keyToDelete = box.keys.firstWhere((k) => box.get(k) == allergy, orElse: () => null);
      if (keyToDelete != null) {
        box.delete(keyToDelete);
      }
    } else {
      state = [...state, allergy];
      box.add(allergy);
    }
  }
}

// History Provider
final historyProvider = NotifierProvider<HistoryNotifier, List<ScanHistoryItem>>(() {
  return HistoryNotifier();
});

class HistoryNotifier extends Notifier<List<ScanHistoryItem>> {
  @override
  List<ScanHistoryItem> build() {
    return _loadFromHive();
  }

  List<ScanHistoryItem> _loadFromHive() {
    final box = HiveStorage.getHistoryBox();
    return box.values.toList().reversed.toList();
  }

  void addHistoryItem(ScanHistoryItem item) {
    final box = HiveStorage.getHistoryBox();
    box.add(item);
    state = [item, ...state];
  }
}
