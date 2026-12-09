import 'package:go_router/go_router.dart';
import 'package:nexus_tpsh/features/basic_welcome/presentation/foundation.dart';

final applicationRouter = GoRouter(
    routes: [
      GoRoute(name: "foundation", path: "/", builder: (context, state) => Foundation()),
    ]
);