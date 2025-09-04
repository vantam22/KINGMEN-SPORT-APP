import 'package:flutter/material.dart';

import 'package:giaydep_app/view/common_view/login_screen.dart';
import 'package:giaydep_app/view/customer/blogs/blogs_screen.dart';
import 'package:giaydep_app/view/customer/customer_home/customer_root_screen.dart';

import '../view/address_customer/address_customer_main.dart';

class drawerComponent extends StatefulWidget {
  const drawerComponent({super.key});

  @override
  State<drawerComponent> createState() => _drawerComponentState();
}

class _drawerComponentState extends State<drawerComponent> {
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
            leading: Icon(Icons.shopping_bag),
            title: Text('Trang mua hàng'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CustomerRootScreen()),
              ); // Đóng drawer
              // Xử lý điều hướng
            },
          ),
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
            leading: Icon(Icons.support_agent),
            title: Text('Hỗ trợ'),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text('Hãy gọi đến hotline'),
                    content: Text(
                      '0947560075',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.red,
                      ),
                    ),
                    //contentTextStyle: TextStyle(color: Colors.red),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Đóng dialog
                        },
                        child: Text('Đóng'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Đăng xuất'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
              // Xử lý đăng xuất
            },
          ),
        ],
      ),
    );
  }
}
