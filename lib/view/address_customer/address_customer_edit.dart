import 'package:flutter/material.dart';
import 'package:giaydep_app/model/address.dart';
import 'package:giaydep_app/view/common_view/custom_button.dart';
import 'package:giaydep_app/viewmodel/address_viewmodel.dart';

class AddressEditPage extends StatefulWidget {
  final Address address; // Địa chỉ được truyền vào để chỉnh sửa

  AddressEditPage({required this.address});

  @override
  _AddressEditPageState createState() => _AddressEditPageState();
}

class _AddressEditPageState extends State<AddressEditPage> {
  final _formKey = GlobalKey<FormState>();
  final AddressViewModel _viewModel = AddressViewModel();

  late TextEditingController _streetController;
  late TextEditingController _cityController;
  late TextEditingController _districtController;
  late TextEditingController _wardController;

  @override
  void initState() {
    super.initState();
    // Khởi tạo các controller với dữ liệu từ Address
    _streetController = TextEditingController(text: widget.address.street);
    _cityController = TextEditingController(text: widget.address.city);
    _districtController = TextEditingController(text: widget.address.district);
    _wardController = TextEditingController(text: widget.address.ward);
  }

  /// Hàm cập nhật địa chỉ
  Future<void> _updateAddress() async {
    if (_formKey.currentState!.validate()) {
      Address updatedAddress = Address(
        id: widget.address.id, // ID phải giữ nguyên
        street: _streetController.text.trim(),
        city: _cityController.text.trim(),
        district: _districtController.text.trim(),
        ward: _wardController.text.trim(),
      );

      try {
        await _viewModel.updateAddress(widget.address.id, updatedAddress);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Cập nhật thành công")),
        );

        // Quay lại màn hình trước sau khi lưu
        Navigator.pop(context, updatedAddress);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("cập nhật thất bại: $e")),
        );
      }
    }
  }

  @override
  void dispose() {
    // Giải phóng controller để tránh rò rỉ bộ nhớ
    _streetController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _wardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Cập nhật địa chỉ", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Street Input
              TextFormField(
                controller: _cityController,
                decoration: InputDecoration(
                  labelText: 'Tỉnh/Thành phố',
                  fillColor: Colors.white,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange, width: 2.0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập thông tin';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // City Input
              TextFormField(
                controller: _districtController,
                decoration: InputDecoration(
                  labelText: 'Quận/Huyện',
                  fillColor: Colors.white,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange, width: 2.0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập đủ thông tin';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // District Input
              TextFormField(
                controller: _wardController,
                decoration: InputDecoration(
                  labelText: 'Phường/Xã',
                  fillColor: Colors.white,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange, width: 2.0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập đủ thông tin';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Ward Input
              TextFormField(
                controller: _streetController,
                decoration: InputDecoration(
                  labelText: 'Đường, số nhà',
                  fillColor: Colors.white,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange, width: 2.0),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide:
                        const BorderSide(color: Colors.redAccent, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập thông tin';
                  }
                  return null;
                },
              ),
              SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: CustomButton(
                    onPressed: _updateAddress,
                    text: "Cập nhật",
                    textColor: Colors.white,
                    bgColor: Colors.deepOrangeAccent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
