import 'package:my_challenges/features/data/datasources/local_datasource.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';

abstract class ChallengeRepository {
  Future<List<ChallengeModel>> getAllChallenges();
  Future<void> addChallenge(ChallengeModel challenge);
  Future<void> updateChallenge(ChallengeModel challenge);
}

class ChallengeRepositoryImpl implements ChallengeRepository {
  ChallengeRepositoryImpl({required this.localDataSource});
  final ChallengeLocalDataSource localDataSource;

  @override
  Future<List<ChallengeModel>> getAllChallenges() {
    return localDataSource.getAllChallenges();
  }

  @override
  Future<void> addChallenge(ChallengeModel challenge) {
    return localDataSource.addChallenge(challenge);
  }

  @override
  Future<void> updateChallenge(ChallengeModel challenge) {
    return localDataSource.updateChallenge(challenge);
  }
}
