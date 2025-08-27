import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';
import 'package:my_challenges/features/data/repositories/challenge_repository_impl.dart';

part 'challenge_state.dart';

class ChallengeCubit extends Cubit<ChallengeState> {
  ChallengeCubit(this._challengeRepository) : super(ChallengeInitial()) {
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _checkExpiredChallenges();
    });
  }
  final ChallengeRepository _challengeRepository;
  Timer? _timer;

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  Future<void> loadChallenges() async {
    try {
      emit(ChallengeLoading());
      final challenges = await _challengeRepository.getAllChallenges();

      _updateStatuses(challenges);
      emit(ChallengeLoaded(challenges));
    } catch (e) {
      emit(ChallengeError('فشل تحميل التحديات: $e'));
    }
  }

  Future<void> addChallenge(ChallengeModel challenge) async {
    if (state is ChallengeLoaded) {
      final currentState = state as ChallengeLoaded;
      try {
        await _challengeRepository.addChallenge(challenge);
        final updatedList = List<ChallengeModel>.from(currentState.challenges)
          ..add(challenge);
        emit(ChallengeLoaded(updatedList));
      } catch (e) {
        emit(ChallengeError('فشل إضافة التحدي: $e'));
      }
    }
  }

  Future<void> updateChallengeStatus(String id, ChallengeStatus status) async {
    if (state is ChallengeLoaded) {
      final currentState = state as ChallengeLoaded;
      final challenges = List<ChallengeModel>.from(currentState.challenges);
      final index = challenges.indexWhere((c) => c.id == id);

      if (index != -1) {
        final challengeToUpdate = challenges[index]
          ..status = status
          ..completionDate = DateTime.now();

        try {
          await _challengeRepository.updateChallenge(challengeToUpdate);
          emit(ChallengeLoaded(challenges));
        } catch (e) {
          emit(ChallengeError('فشل تحديث حالة التحدي: $e'));
        }
      }
    }
  }

  void _checkExpiredChallenges() {
    if (state is ChallengeLoaded) {
      final currentState = state as ChallengeLoaded;
      final challenges = List<ChallengeModel>.from(currentState.challenges);
      final listChanged = _updateStatuses(challenges);

      if (listChanged) {
        emit(ChallengeLoaded(challenges));
      }
    }
  }

  bool _updateStatuses(List<ChallengeModel> challenges) {
    var hasChanged = false;
    final now = DateTime.now();
    for (final challenge in challenges) {
      if (challenge.status == ChallengeStatus.active &&
          now.isAfter(challenge.endDate)) {
        challenge.status = ChallengeStatus.failed;
        _challengeRepository.updateChallenge(challenge);
        hasChanged = true;
      }
    }
    return hasChanged;
  }
}
