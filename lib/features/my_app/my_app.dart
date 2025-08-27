import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_challenges/core/localization/s.dart';
import 'package:my_challenges/core/responsive/responsive_config.dart';
import 'package:my_challenges/core/theme/app_themes.dart';
import 'package:my_challenges/features/data/datasources/local_datasource.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';
import 'package:my_challenges/features/data/repositories/challenge_repository_impl.dart';
import 'package:my_challenges/features/main_layout/cubit/main_layout_cubit.dart';
import 'package:my_challenges/features/main_layout/views/main_layout_screen.dart';
import 'package:my_challenges/features/presentation/cubit/challenge_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final challengeRepository = ChallengeRepositoryImpl(
      localDataSource: ChallengeLocalDataSourceImpl(
        hiveBox: Hive.box<ChallengeModel>('challenges'),
      ),
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ChallengeCubit(challengeRepository)..loadChallenges(),
        ),
        BlocProvider<MainLayoutCubit>(
          create: (context) => MainLayoutCubit(),
        ),
      ],
      child: GestureDetector(
        onTap: () => unfocusScope(context),
        child: MaterialApp(
          title: 'challenges',
          debugShowCheckedModeBanner: false,
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: Appthemes.lightTheme(),
          home: const MainLayout(),
        ),
      ),
    );
  }
}

void unfocusScope(BuildContext context) {
  final currentFocus = FocusScope.of(context);
  if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
    currentFocus.unfocus();
  }
}
