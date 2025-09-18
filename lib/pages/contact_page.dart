import 'package:app_flutter/mui_colors.dart';
import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact Page"),
        backgroundColor: MUIColors.blue,
      ),
    );
  }
}
