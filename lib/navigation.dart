import 'package:app_flutter/mui_colors.dart';
import 'package:flutter/material.dart';
import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/gallery_page.dart';
import 'pages/home_page.dart';
import 'pages/projects_page.dart';


class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  MainNavigationPageState createState() => MainNavigationPageState();
}


class MainNavigationPageState extends State {
  int _selectedIndex = 2;

  final PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: [
          AboutPage(),
          ProjectsPage(),
          HomePage(),
          GalleryPage(),
          ContactPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          _pageController.animateToPage(index, duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
        },
        selectedItemColor: MUIColors.blue,
        unselectedItemColor: MUIColors.gray50,
        elevation: 0.0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "About Me"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Projects"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: "Gallery"),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: "Contacts"),
        ],
      ),
    );

    @override
    void dispose() {
      _pageController.dispose();
      super.dispose();
    }
  }
}