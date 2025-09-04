import 'package:flutter/material.dart';
import 'package:giaydep_app/view/common_view/login_screen.dart';
import 'package:provider/provider.dart';

import '../../utils/image_path.dart';
import '../../utils/notification_controller.dart';
import '../../viewmodel/auth_viewmodel.dart';

import '../../viewmodel/order_viewmodel.dart';
import '../../viewmodel/post_viewmodel.dart';
import '../../viewmodel/product_viewmodel.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  late AuthViewModel authViewModel;
  late ProductViewModel productViewModel;
  late PostViewModel postViewModel;
  late OrderViewModel orderViewModel;
  final notifController = NotificationController();
  @override
  void initState() {
    super.initState();

    notifController.checkPermission();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    authViewModel = Provider.of<AuthViewModel>(context, listen: true);
    productViewModel = Provider.of<ProductViewModel>(context, listen: true);
    postViewModel = Provider.of<PostViewModel>(context, listen: true);
    orderViewModel = Provider.of<OrderViewModel>(context, listen: true);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          ImagePath.imgLogo,
          width: 96,
          height: 96,
        ),
      ),
    );
  }
}
