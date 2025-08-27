// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ChallengeModelAdapter extends TypeAdapter<ChallengeModel> {
  @override
  final int typeId = 0;

  @override
  ChallengeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChallengeModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      category: fields[4] as String,
      level: fields[5] as ChallengeLevel,
      startDate: fields[6] as DateTime,
      endDate: fields[7] as DateTime,
      status: fields[8] as ChallengeStatus,
      imagePath: fields[3] as String?,
      completionDate: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ChallengeModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imagePath)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.level)
      ..writeByte(6)
      ..write(obj.startDate)
      ..writeByte(7)
      ..write(obj.endDate)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.completionDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChallengeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ChallengeLevelAdapter extends TypeAdapter<ChallengeLevel> {
  @override
  final int typeId = 1;

  @override
  ChallengeLevel read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ChallengeLevel.light;
      case 1:
        return ChallengeLevel.medium;
      case 2:
        return ChallengeLevel.strong;
      default:
        return ChallengeLevel.light;
    }
  }

  @override
  void write(BinaryWriter writer, ChallengeLevel obj) {
    switch (obj) {
      case ChallengeLevel.light:
        writer.writeByte(0);
        break;
      case ChallengeLevel.medium:
        writer.writeByte(1);
        break;
      case ChallengeLevel.strong:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChallengeLevelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ChallengeStatusAdapter extends TypeAdapter<ChallengeStatus> {
  @override
  final int typeId = 2;

  @override
  ChallengeStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ChallengeStatus.active;
      case 1:
        return ChallengeStatus.success;
      case 2:
        return ChallengeStatus.failed;
      default:
        return ChallengeStatus.active;
    }
  }

  @override
  void write(BinaryWriter writer, ChallengeStatus obj) {
    switch (obj) {
      case ChallengeStatus.active:
        writer.writeByte(0);
        break;
      case ChallengeStatus.success:
        writer.writeByte(1);
        break;
      case ChallengeStatus.failed:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChallengeStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
