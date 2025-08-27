import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:my_challenges/features/presentation/screens/add_challenge_screen.dart';
import 'package:my_challenges/features/presentation/screens/analysis_screen.dart';
import 'package:my_challenges/features/presentation/screens/challenges_screen.dart';

part 'main_layout_state.dart';

class MainLayoutCubit extends Cubit<MainLayoutState> {
  MainLayoutCubit() : super(MainLayoutInitial());
  List<Widget> screens = [
    const ChallengesScreen(),
    const AddChallengeScreen(),
    const AnalysisScreen(),
  ];
  int currentIndex = 0;
  void changeNavBarIndex(int index) {
    currentIndex = index;
    emit(ChangeNavBarState());
  }
}
