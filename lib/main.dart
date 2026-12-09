import 'package:flutter/material.dart';
import 'package:nexus_tpsh/core/router/grouter.dart';
import 'package:nexus_tpsh/features/basic_welcome/presentation/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: String.fromEnvironment('DB_URL'),
    publishableKey: String.fromEnvironment("DB_PUBLISHABLE_KEY"),
  );
  runApp(const NexusApp());
}

class NexusApp extends StatelessWidget {
  const NexusApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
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
