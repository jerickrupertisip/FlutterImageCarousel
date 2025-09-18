import 'package:app_flutter/mui_colors.dart';
import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Gallery Page"),
        backgroundColor: MUIColors.blue,
      ),
    );
  }
}
