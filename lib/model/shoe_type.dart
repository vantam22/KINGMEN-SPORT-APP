enum ShoeType { giaydabong, dongphuc, balo, phukien }

extension ParseToString on ShoeType {
  String toShortString() {
    return toString().split('.').last;
  }
}
