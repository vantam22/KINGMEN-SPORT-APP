import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:giaydep_app/model/address.dart';

class AddressViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection để lưu trữ Address trên Firebase
  final String collectionPath = "addresses";

  /// Thêm một Address mới vào Firebase
  Future<void> addAddress(Address address) async {
    try {
      DocumentReference docRef =
          await _firestore.collection(collectionPath).add(address.toJson());
      // Gán ID Firebase cho address
      await docRef.update({'id': docRef.id});
      print("Address added successfully with ID: ${docRef.id}");
    } catch (e) {
      print("Failed to add address: $e");
    }
  }

  /// Lấy danh sách tất cả Address từ Firebase
  Future<List<Address>> getAddresses() async {
    try {
      QuerySnapshot snapshot =
          await _firestore.collection(collectionPath).get();
      return snapshot.docs.map((doc) {
        return Address.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print("Failed to fetch addresses: $e");
      return [];
    }
  }

  /// Lấy Address theo ID
  Future<Address?> getAddressById(String id) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(collectionPath).doc(id).get();
      if (doc.exists) {
        return Address.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print("Failed to fetch address by ID: $e");
      return null;
    }
  }

  /// Cập nhật Address theo ID
  Future<void> updateAddress(String id, Address address) async {
    try {
      await _firestore
          .collection(collectionPath)
          .doc(id)
          .update(address.toJson());
      print("Address updated successfully!");
    } catch (e) {
      print("Failed to update address: $e");
    }
  }

  /// Xóa Address theo ID
  Future<void> deleteAddress(String id) async {
    try {
      await _firestore.collection(collectionPath).doc(id).delete();
      print("Address deleted successfully!");
    } catch (e) {
      print("Failed to delete address: $e");
    }
  }
}
