import 'package:flutter/material.dart';
import 'package:giaydep_app/view/admin/admin_main.dart';

import 'package:giaydep_app/view/customer/blogs/blogs_screen.dart';

import '../view/address_customer/address_customer_main.dart';
import '../view/common_view/select_role.dart';

class DrawerAdmin extends StatefulWidget {
  const DrawerAdmin({super.key});

  @override
  State<DrawerAdmin> createState() => _DrawAdmin();
}

class _DrawAdmin extends State<DrawerAdmin> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            height: 270, // Đặt chiều cao cho DrawerHeader
            child: DrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/KINGMENSPORT.png'), // Hình nền của DrawerHeader
                  fit: BoxFit.cover, // Căn chỉnh hình ảnh bao phủ toàn bộ khung
                ),
              ),
              child: SizedBox(),
            ),
          ),
          ListTile(
            leading: Icon(Icons.admin_panel_settings),
            title: Text('Trang quản lý'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminMain()),
              ); // Đóng drawer
              // Xử lý điều hướng
            },
          ),
          // ListTile(
          //   leading: Icon(Icons.shopping_bag),
          //   title: Text('Trang mua hàng'),
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (context) => CustomerRootScreen()),
          //     ); // Đóng drawer
          //     // Xử lý điều hướng
          //   },
          // ),
          ListTile(
            leading: Icon(Icons.maps_home_work_rounded),
            title: Text('Địa chỉ'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddressListPage()),
              ); // Đóng drawer
              // Xử lý điều hướng
            },
          ),
          ListTile(
            leading: Icon(Icons.add_comment_rounded),
            title: Text('Đánh giá'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BlogsScreen()),
              );
              // Xử lý điều hướng
            },
          ),

          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Đăng xuất'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SelectRole()),
              );
              // Xử lý đăng xuất
            },
          ),
        ],
      ),
    );
  }
}
