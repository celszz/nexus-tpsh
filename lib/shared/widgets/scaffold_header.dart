import 'package:flutter/material.dart';
import 'package:nexus_tpsh/core/constants/consts.dart';

class ScaffoldHeader {
  static AppBar build({required String text}){
    return AppBar(
      title: Center(
        child: Text(
          text,
          style: TextStyle(
            //fontSize: NexusConstants.headerTextFontSize,
          ),
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.vertical(
          bottom: Radius.circular(NexusConstants.borderRadius))
      ),
    );
  }
}