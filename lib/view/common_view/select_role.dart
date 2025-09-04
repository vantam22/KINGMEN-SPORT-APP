import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../model/roles_type.dart';
import '../../viewmodel/auth_viewmodel.dart';
import '../../viewmodel/notification_viewmodel.dart';
import '../../viewmodel/product_viewmodel.dart';
import 'custom_button.dart';
import 'login_screen.dart';

class SelectRole extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SelectRole();
}

class _SelectRole extends State<SelectRole> {
  AuthViewModel authViewModel = AuthViewModel();
  ProductViewModel productViewModel = ProductViewModel();
  int selectedRole = 1;

  @override
  void initState() {
    super.initState();
    NotificationViewModel().getAllFCMTokens();
  }

  void moveToLoginScreen(RolesType rolesType) {
    authViewModel.onRolesChanged(rolesType);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ListTile(
              leading: Switch(
                value: selectedRole == 1,
                onChanged: (bool value) {
                  setState(() {
                    selectedRole = value ? 1 : 0;
                  });
                },
                activeColor: Colors.red.shade900,
                inactiveTrackColor: Colors.grey[300],
              ),
              title: Row(
                children: [
                  Icon(Icons.person, color: Colors.blue),
                  const SizedBox(width: 10),
                  const Text('Khách hàng'),
                ],
              ),
            ),
            ListTile(
              leading: Switch(
                value: selectedRole == 2,
                onChanged: (bool value) {
                  setState(() {
                    selectedRole = value ? 2 : 0;
                  });
                },
                activeColor: Colors.red.shade900,
                inactiveTrackColor: Colors.grey[300],
              ),
              title: Row(
                children: [
                  Icon(Icons.business_center, color: Colors.red),
                  SizedBox(width: 10),
                  Text('Admin'),
                ],
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: CustomButton(
                  onPressed: () {
                    RolesType rolesType = RolesType.none;
                    //Check selected roles
                    if (selectedRole == 1) {
                      rolesType = RolesType.customer;
                    } else if (selectedRole == 2) {
                      rolesType = RolesType.admin;
                    } else {
                      rolesType = RolesType.none;
                    }

                    if (rolesType == RolesType.customer ||
                        rolesType == RolesType.admin) {
                      //set roles type and move to login screen
                      moveToLoginScreen(rolesType);
                    } else {
                      Fluttertoast.showToast(
                          msg: "Vui lòng chọn vai trò của bạn.",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.black45,
                          textColor: Colors.white,
                          fontSize: 12.0);
                    }
                  },
                  text: "Xác nhận",
                  textColor: Colors.white,
                  bgColor: Colors.red.shade900),
            )
          ],
        ),
      ),
    );
  }
}
