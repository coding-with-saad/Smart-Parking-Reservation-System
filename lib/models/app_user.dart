
class AppUser {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String profileImage;
  final String vehicleNumber;
  final DateTime? createdAt;
  final bool isVerified;

  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber = '',
    this.profileImage = '',
    this.vehicleNumber = '',
    this.createdAt,
    this.isVerified = false,
  });

  // Convert API JSON into AppUser object
  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      profileImage: json['profileImage']?.toString() ?? '',
      vehicleNumber: json['vehicleNumber']?.toString() ?? '',
      createdAt: DateTime.tryParse(
        json['createdAt']?.toString() ?? '',
      ),
      isVerified: json['isVerified'] as bool? ?? false,
    );
  }

  // Convert AppUser object into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'vehicleNumber': vehicleNumber,
      'createdAt': createdAt?.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  // Create a copy with updated information
  AppUser copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profileImage,
    String? vehicleNumber,
    bool? isVerified,
  }) {
    return AppUser(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      createdAt: createdAt,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
