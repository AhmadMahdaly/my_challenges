import 'package:flutter/material.dart';

import 'package:my_challenges/core/init/initializer.dart';
import 'package:my_challenges/features/my_app/my_app.dart';

void main() async {
  await initializeApp();
  runApp(const MyApp());
}
