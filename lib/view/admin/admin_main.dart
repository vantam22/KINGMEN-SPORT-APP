import 'package:flutter/material.dart';
import 'package:giaydep_app/components/drawer_admin.dart';
import 'package:giaydep_app/view/admin/product_management_screen.dart';
import 'package:giaydep_app/view/admin/sales_management_screen.dart';
import 'package:giaydep_app/view/customer/blogs/blogs_screen.dart';

import '../common_view/profile_screen.dart';

class AdminMain extends StatefulWidget {
  const AdminMain({Key? key}) : super(key: key);

  @override
  State<AdminMain> createState() => _AdminMainState();
}

class _AdminMainState extends State<AdminMain> {
  int i = 0;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        drawer: const DrawerAdmin(),
        appBar: AppBar(
          backgroundColor: Colors.deepOrangeAccent,
          iconTheme: IconThemeData(color: Colors.white),
          centerTitle: true,
          title: Text(
            'Trang quản lý',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 4,
                        color: Colors.blue,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ProfileScreen()),
                            );
                          },
                          child: Container(
                            height: 100,
                            child: ListTile(
                              leading: Icon(Icons.person,
                                  color: Colors.white), // Hình ảnh người dùng
                              title: Text(
                                'Hồ Sơ',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Card(
                        elevation: 4,
                        color: Colors.green,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      ProductManagementScreen()),
                            );
                          },
                          child: Container(
                            height: 100,
                            child: ListTile(
                              leading: Icon(Icons.shopping_cart,
                                  color: Colors.white), // Hình ảnh giỏ hàng
                              title: Text(
                                'Sản Phẩm',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 4,
                        color: Colors.green,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BlogsScreen()),
                            );
                          },
                          child: Container(
                            height: 100,
                            child: ListTile(
                              leading: Icon(Icons.work,
                                  color: Colors.white), // Hình ảnh nhân viên
                              title: Text(
                                'Đánh Giá Sản Phẩm',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Card(
                        elevation: 4,
                        color: Colors.blue,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      SalesManagementScreen()),
                            );
                          },
                          child: Container(
                            height: 100,
                            child: ListTile(
                              leading: Icon(Icons.assignment,
                                  color: Colors.white), // Hình ảnh đơn hàng
                              title: Text(
                                'Đơn Đặt Hàng',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
