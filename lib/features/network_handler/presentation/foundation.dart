import 'package:flutter/material.dart';
import 'package:nexus_tpsh/features/network_handler/data/network_state_parser.dart';
import 'package:nexus_tpsh/features/network_handler/presentation/connection_error.dart';
import 'package:nexus_tpsh/features/network_handler/presentation/loading_screen.dart';

class Foundation extends StatefulWidget {
  const Foundation({super.key});

  @override
  State<Foundation> createState() => _FoundationState();
}

class _FoundationState extends State<Foundation> {
  late Future<Map<String, bool>> _futureHealthStatus;
  @override
  void initState() {
    super.initState();
    _futureHealthStatus = checkHealth();
  }
  void _retryConnection(){
    setState(() {
      _futureHealthStatus = checkHealth();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: _futureHealthStatus, builder: (context, snapshot){
      if (snapshot.connectionState == ConnectionState.waiting){
        return LoadingScreen(type: LoadingScreenType.loading);
      }
      if (snapshot.hasError){
        return LoadingScreen(type: LoadingScreenType.error);
      }
      if (snapshot.hasData){
        if (!snapshot.data!["database"]! || !snapshot.data!["auth"]! || !snapshot.data!["functions"]!){
          return ConnectionError(onRetry: _retryConnection);
        }
        return Text("all req 200 OK");
      }
      return LoadingScreen(type: LoadingScreenType.unexpected);
    });
  }
}

