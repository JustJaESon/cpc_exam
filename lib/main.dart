import 'package:flutter/material.dart';

import 'app.dart';
import 'components/core/service_locator/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();

  runApp(const MyApp());
}
