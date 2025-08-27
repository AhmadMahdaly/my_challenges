import 'package:hive/hive.dart';

part 'challenge_model.g.dart';

@HiveType(typeId: 1)
enum ChallengeLevel {
  @HiveField(0)
  light,

  @HiveField(1)
  medium,

  @HiveField(2)
  strong,
}

@HiveType(typeId: 2)
enum ChallengeStatus {
  @HiveField(0)
  active,

  @HiveField(1)
  success,

  @HiveField(2)
  failed,
}

@HiveType(typeId: 0)
class ChallengeModel extends HiveObject {
  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.imagePath,
    this.completionDate,
  });
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String? imagePath;

  @HiveField(4)
  final String category;

  @HiveField(5)
  final ChallengeLevel level;

  @HiveField(6)
  final DateTime startDate;

  @HiveField(7)
  final DateTime endDate;

  @HiveField(8)
  ChallengeStatus status;

  @HiveField(9)
  DateTime? completionDate;
}
