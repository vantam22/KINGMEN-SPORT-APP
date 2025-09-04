import 'package:flutter/material.dart';
import 'package:giaydep_app/main.dart';
import 'package:giaydep_app/model/product.dart';
import 'package:giaydep_app/utils/common_func.dart';
import 'package:giaydep_app/utils/image_path.dart';

import 'package:giaydep_app/viewmodel/auth_viewmodel.dart';

// ignore: must_be_immutable
class ProductDetailsAdmin extends StatefulWidget {
  Product product;
  ProductDetailsAdmin({required this.product});

  @override
  State<ProductDetailsAdmin> createState() => _ProductDetailsAdminState();
}

class _ProductDetailsAdminState extends State<ProductDetailsAdmin> {
  AuthViewModel authViewModel = AuthViewModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        title: const Text(
          "Chi tiết sản phẩm",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            )),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: productItemImage()),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Text(
                    widget.product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const Divider(
                thickness: 0.5,
                color: Colors.green,
                height: 16,
              ),
              Center(
                child: Text(
                  "${formatCurrency.format(widget.product.price)}",
                  style: const TextStyle(color: Colors.redAccent, fontSize: 16),
                ),
              ),
              Center(
                child: Text(
                  "Thể loại: ${CommonFunc.getSenDaNameByType(widget.product.type)}",
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
              const Divider(
                thickness: 0.5,
                color: Colors.green,
                height: 16,
              ),
              // const SizedBox(height: 30),
              // Center(
              //   child: ElevatedButton(
              //     onPressed: () {
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) =>
              //               ConfirmOrderScreen(product: widget.product),
              //         ),
              //       );
              //     },
              //     // style: ElevatedButton.styleFrom(
              //     //   backgroundColor:
              //     //       Colors.deepOrangeAccent, // Màu nền của nút mua hàng
              //     //   padding: const EdgeInsets.symmetric(
              //     //       horizontal: 40, vertical: 12),
              //     //   textStyle: const TextStyle(fontSize: 16),
              //     // ),
              //     // child: const Text(
              //     //   "Mua hàng",
              //     //   style: TextStyle(color: Colors.white),
              //     // ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // Hàm hiển thị ảnh sản phẩm
  Widget productItemImage() {
    if (widget.product.image.isNotEmpty) {
      return Image.network(
        widget.product.image,
        width: 200, // Cập nhật chiều rộng ảnh cho phù hợp
        height: 200, // Cập nhật chiều cao ảnh cho phù hợp
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
      );
    } else {
      return Image.asset(
        ImagePath.imgImageUpload,
        width: 200,
        height: 200,
      );
    }
  }
}
