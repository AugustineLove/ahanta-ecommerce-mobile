class DriverData {
  final String id;
  final String fullName;
  final String brandName;
  final String phoneNumber;
  final String brandUrl;
  final String logoUrl;
  double? rating;
  final String deliveryTime;
  final bool isPopular;
  final String category;
  final String vehicleType;
  final String vehicleColor;
  String? vendorNumber;
  final String vehicleNumber;
  int? reviewCount;
  final List listOfServices;
  String? description;
  String? label;

  DriverData({
    required this.id,
    required this.fullName,
    required this.brandName,
    required this.phoneNumber,
    required this.brandUrl,
    required this.logoUrl,
    this.rating,
    required this.deliveryTime,
    required this.isPopular,
    required this.category,
    required this.vehicleType,
    required this.vehicleColor,
    this.vendorNumber,
    required this.vehicleNumber,
    this.reviewCount,
    required this.listOfServices,
    this.description,
    this.label,
  });

    factory DriverData.fromFirestore(String id, Map<String, dynamic> data) {
      final personalInfo = data['personalInfo'] ?? {};
      final vehicleInfo = data['vehicleInfo'] ?? {};
    return DriverData(
      id: id,
      fullName: personalInfo['fullName'] ?? '',
      brandName: data['brandName'] ?? '',
      phoneNumber: personalInfo['phoneNumber'] ?? '',
      brandUrl: data['brandUrl'] ?? '',
      logoUrl: data['logoUrl'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      deliveryTime: data['deliveryTime'] ?? '',
      isPopular: data['isPopular'] ?? false,
      category: data['category'] ?? '',
      vehicleType: vehicleInfo['vehicleType'] ?? '',
      vehicleColor: vehicleInfo['vehicleColor'] ?? '',
      vehicleNumber: vehicleInfo['vehicleNumber'] ?? '',
      reviewCount: data['reviewCount'] ?? 0,
      listOfServices: vehicleInfo['services'] ?? [],
      description: vehicleInfo['description'],
      label: vehicleInfo['label'] ?? '',
    );
  }
}

