import 'package:hive/hive.dart';

class PasswordHistory {
  final String id;
  final String password;
  final String strength;
  final DateTime timestamp;

  PasswordHistory({
    required this.id,
    required this.password,
    required this.strength,
    required this.timestamp,
  });
}

class PasswordHistoryAdapter extends TypeAdapter<PasswordHistory> {
  @override
  final int typeId = 0;

  @override
  PasswordHistory read(BinaryReader reader) {
    final fieldsCount = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < fieldsCount; i++) reader.readByte(): reader.read(),
    };
    return PasswordHistory(
      id: fields[0] as String,
      password: fields[1] as String,
      strength: fields[2] as String,
      timestamp: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, PasswordHistory obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.password)
      ..writeByte(2)
      ..write(obj.strength)
      ..writeByte(3)
      ..write(obj.timestamp);
  }
}
