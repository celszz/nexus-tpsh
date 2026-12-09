import 'package:flutter/material.dart';
enum LoadingScreenType {loading, error, unexpected}

class LoadingScreen extends StatelessWidget {
  final LoadingScreenType type;
  const LoadingScreen({super.key, required this.type});


  @override
  Widget build(BuildContext context) {
    if (type == LoadingScreenType.loading){
      return Scaffold(

      );
    }else if(type == LoadingScreenType.error){
      return Scaffold();
    }
    return Scaffold();
  }
}
