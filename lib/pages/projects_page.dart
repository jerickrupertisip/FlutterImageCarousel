import 'package:app_flutter/mui_colors.dart';
import 'package:flutter/material.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Projects Page"),
        backgroundColor: MUIColors.blue,
      ),
    );
  }
}
