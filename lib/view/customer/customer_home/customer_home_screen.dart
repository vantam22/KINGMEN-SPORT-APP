// ignore_for_file: unused_import

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:giaydep_app/main.dart';
import 'package:giaydep_app/view/customer/cart/cart_screen.dart';

import '../../../components/drawer_component.dart';
import '../../../model/product.dart';
import '../../../model/status.dart';
import '../../../utils/common_func.dart';
import '../../../viewmodel/product_viewmodel.dart';
import '../../common_view/product_details_screen.dart';
import '../../common_view/product_item_customer_view.dart';
import 'package:badges/badges.dart' as badges;

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CustomerHomeScreen();
}

class _CustomerHomeScreen extends State<CustomerHomeScreen> {
  ProductViewModel productViewModel = ProductViewModel();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      productViewModel.getAllProduct();
      productViewModel.getProductStream.listen((status) {
        if (status == Status.loading) {
          // Show loading indicator if necessary
        } else if (status == Status.completed) {
          if (mounted) {
            reloadView();
          }
        } else {
          // Handle error status if necessary
        }
      });
    });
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
        drawer: drawerComponent(),
        appBar: AppBar(
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(
            color: Colors.white,
          ),
          backgroundColor: Colors.deepOrangeAccent,
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                showSearch(
                  context: context,
                  delegate: ProductSearchDelegate(productViewModel.products),
                );
              },
              icon: const Icon(Icons.search),
            ),
            IconButton(
              onPressed: () {
                CommonFunc.goToCartScreen();
              },
              icon: const Icon(Icons.shopping_cart_outlined),
              iconSize: 30,
            ),
            IconButton(
              onPressed: () {
                CommonFunc.goToProfileScreen();
              },
              icon: const Icon(Icons.person),
              iconSize: 30,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(0),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Carousel Slider
                CarouselSlider(
                  options: CarouselOptions(
                    height: 200.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.8,
                  ),
                  items: [
                    'assets/images/varpo.jpeg',
                    'assets/images/varpo15.jpg',
                    'assets/images/mu12.jpg',
                    'assets/images/obm.jpg',
                  ].map((i) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          margin: const EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: const BoxDecoration(
                            color: Colors.orange,
                          ),
                          child: Image.asset(
                            i,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                // Main Product Categories
                _buildProductCategory(
                    "Giày đá bóng", productViewModel.listGiayDaBong),
                _buildProductCategory(
                    "Đồng phục đá bóng", productViewModel.listDongPhuc),
                _buildProductCategory("Balo", productViewModel.listBalo),
                _buildProductCategory("Phụ kiện", productViewModel.listPhuKien),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductCategory(String title, List<Product> products) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          products.isNotEmpty
              ? SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return ProductItemCustomerView(product: products[index]);
                    },
                  ),
                )
              : const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Không có dữ liệu',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
        ],
      ),
    );
  }
}

// Search Delegate for Product Search
class ProductSearchDelegate extends SearchDelegate<Product?> {
  final List<Product> products;

  ProductSearchDelegate(this.products);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return results.isNotEmpty
        ? ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  leading: SizedBox(
                    width: 60,
                    height: 60,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        results[index].image, // Thay imagePath bằng image
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(results[index].name),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailsScreen(product: results[index]),
                      ),
                    );
                  },
                ),
              );
            },
          )
        : const Center(
            child: Text("Không tìm thấy sản phẩm nào."),
          );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const Center(
        child: Text("Nhập từ khóa để tìm kiếm sản phẩm."),
      );
    } else {
      final suggestions = products
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();

      return ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: SizedBox(
              width: 50,
              height: 50,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  suggestions[index].image, // Thay imagePath bằng image
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: Text(suggestions[index].name),
            onTap: () {
              query = suggestions[index].name;
              showResults(context);
            },
          );
        },
      );
    }
  }
}
