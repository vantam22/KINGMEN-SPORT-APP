class Address {
  String id = '';
  String street = '';
  String city = '';
  String district = '';
  String ward = '';

  Address(
      {required this.id,
      required this.street,
      required this.city,
      required this.district,
      required this.ward});

  // Convert từ JSON sang Address
  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    street = json['street'];
    city = json['city'];
    district = json['district'];
    ward = json['ward'];
  }

  // Chuyển từ Address sang JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'street': street,
      'city': city,
      'district': district,
      'ward': ward,
    };
  }
}
