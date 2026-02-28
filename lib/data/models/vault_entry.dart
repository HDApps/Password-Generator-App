import 'package:hive/hive.dart';

class VaultEntry {
  final String id;
  final String title;
  final String? username;
  final String password;
  final String? description;
  final DateTime timestamp;

  VaultEntry({
    required this.id,
    required this.title,
    this.username,
    required this.password,
    this.description,
    required this.timestamp,
  });
}

class VaultEntryAdapter extends TypeAdapter<VaultEntry> {
  @override
  final int typeId = 1;

  @override
  VaultEntry read(BinaryReader reader) {
    final fieldsCount = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < fieldsCount; i++) reader.readByte(): reader.read(),
    };
    return VaultEntry(
      id: fields[0] as String,
      title: fields[1] as String,
      username: fields[2] as String?,
      password: fields[3] as String,
      description: fields[4] as String?,
      timestamp: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, VaultEntry obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.username)
      ..writeByte(3)
      ..write(obj.password)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.timestamp);
  }
}
