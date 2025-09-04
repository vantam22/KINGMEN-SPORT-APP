import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../main.dart';
import '../../../model/address.dart';
import '../../../model/my_order.dart';
import '../../../model/order_status.dart';
import '../../../model/product.dart';
import '../../../utils/common_func.dart';
import '../../../utils/image_path.dart';
import '../../../viewmodel/order_viewmodel.dart';
import '../../../viewmodel/address_viewmodel.dart';
import '../../common_view/custom_button.dart';

class ConfirmOrderScreen extends StatefulWidget {
  final Product product;

  ConfirmOrderScreen({Key? key, required this.product}) : super(key: key);

  @override
  State<ConfirmOrderScreen> createState() => _ConfirmOrderScreenState();
}

class _ConfirmOrderScreenState extends State<ConfirmOrderScreen> {
  OrderViewModel orderViewModel = OrderViewModel();
  AddressViewModel addressViewModel = AddressViewModel();
  TextEditingController customerNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  int orderQuantity = 1;
  double totalPrice = 0;

  Address? selectedAddress;
  late Future<List<Address>> _addressesFuture;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      totalPrice = widget.product.price;
      reloadView();
    });
    _addressesFuture = addressViewModel.getAddresses();
  }

  void reloadView() {
    setState(() {});
  }

  void incrementQuantity() {
    orderQuantity += 1;
    totalPrice = widget.product.price * orderQuantity;
    reloadView();
  }

  void decrementQuantity() {
    if (orderQuantity > 1) {
      orderQuantity -= 1;
      totalPrice = widget.product.price * orderQuantity;
      reloadView();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.deepOrangeAccent,
          centerTitle: true,
          title: const Text(
            "Đặt hàng",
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
            ),
          ),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Đơn hàng",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
                const Divider(
                  thickness: 0.5,
                  color: Colors.green,
                  height: 16,
                ),
                orderDetail(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: decrementQuantity,
                      child: const Icon(Icons.remove),
                    ),
                    Text(
                      "$orderQuantity",
                      style: const TextStyle(fontSize: 16),
                    ),
                    TextButton(
                      onPressed: incrementQuantity,
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
                Text(
                  "Tổng tiền: ${formatCurrency.format(totalPrice)}",
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Padding(padding: EdgeInsets.only(top: 8)),
                const Text(
                  "Thông tin khách hàng",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                const Divider(
                  thickness: 0.5,
                  color: Colors.green,
                  height: 16,
                ),
                contactInfo(),
                SizedBox(height: 8.0),
                const Text(
                  "Địa chỉ giao hàng",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
                const Divider(
                  thickness: 0.5,
                  color: Colors.green,
                  height: 16,
                ),
                selectAddressWidget(),
                Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: CustomButton(
                        onPressed: () {
                          String customerName =
                              customerNameController.text.toString().trim();
                          String phoneNumber =
                              phoneNumberController.text.toString().trim();

                          if (customerName.isNotEmpty &&
                              phoneNumber.isNotEmpty &&
                              selectedAddress != null) {
                            MyOrder order = MyOrder(
                              id: UniqueKey().toString(),
                              productImage: widget.product.image,
                              productName: widget.product.name,
                              productPrice: totalPrice,
                              productQuantity: orderQuantity,
                              customerName: customerName,
                              customerEmail:
                                  FirebaseAuth.instance.currentUser?.email ??
                                      '',
                              phoneNumber: phoneNumber,
                              address:
                                  "${selectedAddress!.street}, ${selectedAddress!.ward}, ${selectedAddress!.district}, ${selectedAddress!.city}",
                              status: OrderStatus.NEW.toShortString(),
                              createDate: DateTime.now().toString(),
                              updateDate: DateTime.now().toString(),
                            );
                            orderViewModel.createOrder(order: order);
                            Navigator.of(context).pop();
                          } else {
                            CommonFunc.showToast(
                                "Vui lòng nhập đầy đủ thông tin.");
                          }
                        },
                        text: 'Đặt hàng',
                        textColor: Colors.white,
                        bgColor: Colors.deepOrangeAccent,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget orderDetail() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: productItemImage(),
          ),
        ),
        Text(
          "Tên sản phẩm: ${widget.product.name}",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget contactInfo() {
    return Column(
      children: [
        const Padding(padding: EdgeInsets.only(top: 8.0)),
        TextFormField(
          controller: customerNameController,
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            labelText: "Tên khách hàng",
            fillColor: Colors.white,
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.orange, width: 2.0),
              borderRadius: BorderRadius.circular(12.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const Padding(padding: EdgeInsets.only(top: 10.0)),
        TextFormField(
          controller: phoneNumberController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: "Số điện thoại",
            fillColor: Colors.white,
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.orange, width: 2.0),
              borderRadius: BorderRadius.circular(12.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget selectAddressWidget() {
    return FutureBuilder<List<Address>>(
      future: _addressesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Không có địa chỉ nào."));
        } else {
          List<Address> addresses = snapshot.data!;
          return DropdownButton<Address>(
            isExpanded: true,
            value: selectedAddress,
            hint: const Text("Chọn địa chỉ"),
            onChanged: (Address? newValue) {
              setState(() {
                selectedAddress = newValue!;
              });
            },
            items: addresses.map<DropdownMenuItem<Address>>((Address address) {
              return DropdownMenuItem<Address>(
                value: address,
                child: Text(
                  "${address.street}, ${address.ward}, ${address.district}, ${address.city}",
                ),
              );
            }).toList(),
          );
        }
      },
    );
  }

  Widget productItemImage() {
    if (widget.product.image.isNotEmpty) {
      return Image.network(
        widget.product.image,
        height: 76,
        width: 76,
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
        height: 76,
        width: 76,
      );
    }
  }
}
