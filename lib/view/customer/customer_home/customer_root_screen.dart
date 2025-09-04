import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../blogs/blogs_screen.dart';
import 'customer_home_screen.dart';

class CustomerRootScreen extends StatefulWidget {
  const CustomerRootScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CustomerRootScreen();
}

class _CustomerRootScreen extends State<CustomerRootScreen> {
  int _selectedIndex = 0;
  static final List<Widget> _widgetOptions = <Widget>[
    CustomerHomeScreen(),
    BlogsScreen()
  ];

  @override
  void initState() {
    super.initState();
  }

  void reloadView() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: _widgetOptions.elementAt(_selectedIndex),
      ),
    );
  }
}
