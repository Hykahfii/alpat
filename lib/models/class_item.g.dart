// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ClassItemAdapter extends TypeAdapter<ClassItem> {
  @override
  final int typeId = 0;

  @override
  ClassItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ClassItem(
      id: fields[0] as String,
      name: fields[1] as String,
      teacher: fields[2] as String,
      schedule: fields[3] as String,
      description: fields[4] as String,
      colorIndex: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ClassItem obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.teacher)
      ..writeByte(3)
      ..write(obj.schedule)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.colorIndex);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClassItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
