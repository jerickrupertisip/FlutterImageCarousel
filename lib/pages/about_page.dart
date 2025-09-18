import 'package:app_flutter/mui_colors.dart';
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("About Page"),
        backgroundColor: MUIColors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "My name is Isip, Jerick Rupert",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 12),
            Text(
              "I'm a student in GRC focused with the course of IT. ",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
