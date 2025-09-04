import 'package:flutter/material.dart';
import 'package:giaydep_app/model/address.dart';
import 'package:giaydep_app/view/address_customer/address_customer_create.dart';
import 'package:giaydep_app/view/address_customer/address_customer_edit.dart';
import 'package:giaydep_app/viewmodel/address_viewmodel.dart';

class AddressListPage extends StatefulWidget {
  @override
  _AddressListPageState createState() => _AddressListPageState();
}

class _AddressListPageState extends State<AddressListPage> {
  final AddressViewModel _viewModel = AddressViewModel();

  late Future<List<Address>> _addressesFuture;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  void _loadAddresses() {
    _addressesFuture = _viewModel.getAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Địa chỉ", style: TextStyle(color: Colors.white)),
      ),
      body: FutureBuilder<List<Address>>(
        future: _addressesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No addresses found"));
          } else {
            List<Address> addresses = snapshot.data!;
            return ListView.builder(
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                Address address = addresses[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(address.city),
                    subtitle: Text(
                      "${address.district}, ${address.ward}, ${address.street}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.purple),
                          onPressed: () => _navigateToEditAddress(address),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteAddress(context, address.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddAddress,
        child: Icon(Icons.add),
        tooltip: "Thêm địa chỉ",
      ),
    );
  }

  /// Điều hướng đến màn hình thêm địa chỉ
  void _navigateToAddAddress() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddressCustomerCreate()),
    ).then((_) {
      // Làm mới danh sách sau khi thêm địa chỉ
      setState(() {
        _loadAddresses();
      });
    });
  }

  /// Điều hướng đến màn hình chỉnh sửa địa chỉ
  void _navigateToEditAddress(Address address) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddressEditPage(address: address),
      ),
    ).then((_) {
      // Làm mới danh sách sau khi chỉnh sửa địa chỉ
      setState(() {
        _loadAddresses();
      });
    });
  }

  /// Xóa địa chỉ với ID
  void _deleteAddress(BuildContext context, String id) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Bạn chắc chắn muốn xóa địa chỉ?"),
        actions: [
          TextButton(
            child: Text("Thoát"),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text("Xóa"),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );

    if (confirm) {
      try {
        await _viewModel.deleteAddress(id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Xóa thành công")),
        );
        // Làm mới danh sách sau khi xóa
        setState(() {
          _loadAddresses();
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Xóa thất bại: $e")),
        );
      }
    }
  }
}
