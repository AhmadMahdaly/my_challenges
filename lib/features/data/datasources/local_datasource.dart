import 'package:hive/hive.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';

abstract class ChallengeLocalDataSource {
  Future<List<ChallengeModel>> getAllChallenges();
  Future<void> addChallenge(ChallengeModel challenge);
  Future<void> updateChallenge(ChallengeModel challenge);
}

class ChallengeLocalDataSourceImpl implements ChallengeLocalDataSource {
  ChallengeLocalDataSourceImpl({required this.hiveBox});
  final Box<ChallengeModel> hiveBox;

  @override
  Future<List<ChallengeModel>> getAllChallenges() async {
    return hiveBox.values.toList();
  }

  @override
  Future<void> addChallenge(ChallengeModel challenge) async {
    await hiveBox.put(challenge.id, challenge);
  }

  @override
  Future<void> updateChallenge(ChallengeModel challenge) async {
    await hiveBox.put(challenge.id, challenge);
  }
}
