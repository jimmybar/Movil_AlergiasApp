import 'package:hive/hive.dart';

enum AllergyType {
  dairy, peanuts, gluten, soy, eggs, shellfish, nuts;
}

class AllergyAdapter extends TypeAdapter<AllergyType> {
  @override
  final typeId = 0;

  @override
  AllergyType read(BinaryReader reader) {
    return AllergyType.values[reader.readByte()];
  }

  @override
  void write(BinaryWriter writer, AllergyType obj) {
    writer.writeByte(obj.index);
  }
}
