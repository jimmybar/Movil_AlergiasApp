import 'package:hive/hive.dart';

class ScanHistoryItem {
  final String productName;
  final String scannedText;
  final bool isSafe;
  final DateTime date;

  ScanHistoryItem({
    required this.productName,
    required this.scannedText,
    required this.isSafe,
    required this.date,
  });
}

class ScanHistoryItemAdapter extends TypeAdapter<ScanHistoryItem> {
  @override
  final typeId = 1;

  @override
  ScanHistoryItem read(BinaryReader reader) {
    return ScanHistoryItem(
      productName: reader.readString(),
      scannedText: reader.readString(),
      isSafe: reader.readBool(),
      date: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }

  @override
  void write(BinaryWriter writer, ScanHistoryItem obj) {
    writer.writeString(obj.productName);
    writer.writeString(obj.scannedText);
    writer.writeBool(obj.isSafe);
    writer.writeInt(obj.date.millisecondsSinceEpoch);
  }
}
