import 'package:hive_flutter/hive_flutter.dart';
import '../../features/profile/domain/allergy_model.dart';
import '../../features/scanner/domain/scan_history_model.dart';

class HiveStorage {
  static const String allergiesBoxName = 'allergies_box';
  static const String historyBoxName = 'history_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    Hive.registerAdapter(AllergyAdapter());
    Hive.registerAdapter(ScanHistoryItemAdapter());

    await Hive.openBox<AllergyType>(allergiesBoxName);
    await Hive.openBox<ScanHistoryItem>(historyBoxName);
  }

  static Box<AllergyType> getAllergiesBox() => Hive.box<AllergyType>(allergiesBoxName);
  static Box<ScanHistoryItem> getHistoryBox() => Hive.box<ScanHistoryItem>(historyBoxName);
}
