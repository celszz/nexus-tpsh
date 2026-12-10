import 'package:flutter/material.dart';
import 'package:nexus_tpsh/core/constants/themes/nexus_theme.dart';
import 'package:nexus_tpsh/core/router/grouter.dart';
import 'package:nexus_tpsh/features/basic_welcome/presentation/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await Supabase.initialize(
    url: dotenv.get("DB_URL"),
    publishableKey: dotenv.get("DB_PUBLISHABLE_KEY"),
  );

  runApp(const NexusApp());
}

class NexusApp extends StatelessWidget {
  const NexusApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: NexusTheme.light,
      darkTheme: NexusTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: applicationRouter,

    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Foundation();
  }
}
