import 'package:go_router/go_router.dart';
import 'package:nexus_tpsh/features/network_handler/presentation/foundation.dart';

final applicationRouter = GoRouter(
    routes: [
      GoRoute(name: "foundation", path: "/", builder: (context, state) => Foundation()),
    ]
);