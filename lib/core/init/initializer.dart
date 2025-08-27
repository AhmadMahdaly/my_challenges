import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';
import 'package:path_provider/path_provider.dart';

Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', null);
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);
  Hive
    ..registerAdapter(ChallengeModelAdapter())
    ..registerAdapter(ChallengeLevelAdapter())
    ..registerAdapter(ChallengeStatusAdapter());

  await Hive.openBox<ChallengeModel>('challenges');
  // Bloc.observer = MyBlocObserver();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}
