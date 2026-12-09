import 'package:flutter/material.dart';
import 'package:nexus_tpsh/features/basic_welcome/data/network_state_parser.dart';
import 'package:nexus_tpsh/features/basic_welcome/presentation/connection_error.dart';
import 'package:nexus_tpsh/features/basic_welcome/presentation/loading_screen.dart';

class Foundation extends StatelessWidget {
  const Foundation({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: checkHealth(), builder: (context, snapshot){
      if (snapshot.connectionState == ConnectionState.waiting){
        return LoadingScreen(type: LoadingScreenType.loading,);
      }
      if (snapshot.hasError){
        return LoadingScreen(type: LoadingScreenType.error,);
      }
      if (snapshot.hasData){
        bool dbHealthy = snapshot.data!["database"]!;
        if (!snapshot.data!["database"]! || !snapshot.data!["auth"]!){
          return ConnectionError();
        }
        return Text("all req 200 OK");
      }
      return LoadingScreen(type: LoadingScreenType.unexpected);
    });
  }
}
