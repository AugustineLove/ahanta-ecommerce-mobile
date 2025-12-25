class VendorData {
  final String id;
  final String brandName;
  final String description;
  final String category;
  final String logoUrl;
  final String coverUrl;
  final bool onboardingComplete;
  final String phoneNumber;
  final String location;
  final String area;

  VendorData({
    required this.id,
    required this.brandName,
    required this.description,
    required this.category,
    required this.logoUrl,
    required this.coverUrl,
    required this.onboardingComplete,
    required this.phoneNumber,
    required this.location,
    required this.area,
  });

  factory VendorData.fromFirestore(String id, Map<String, dynamic> data) {
    final businessInfo = data['businessInfo'] ?? {};
    final branding = data['branding'] ?? {};

    return VendorData(
      id: id,
      brandName: businessInfo['brandName'] ?? '',
      description: businessInfo['description'] ?? '',
      category: businessInfo['category'] ?? '',
      logoUrl: branding['logoUrl'] ?? '',
      coverUrl: branding['coverUrl'] ?? '',
      onboardingComplete: data['onboardingComplete'] ?? false,
      phoneNumber: data['phone'] ?? '',
      location: data['location'] ?? '',
      area: data['area'] ?? '',
    );
  }
}
