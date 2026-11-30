class UserProfile {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String phone;
  final String birthDate;
  final String bloodGroup;
  final String department;
  final String companyName;
  final String companyTitle;
  final String address;
  final String city;
  final String state;
  final String country;
  final String role;

  UserProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.phone,
    required this.birthDate,
    required this.bloodGroup,
    required this.department,
    required this.companyName,
    required this.companyTitle,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.role,
  });

  String get fullName => '$firstName $lastName'.trim();

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> company = {};
    if (json['company'] is Map<String, dynamic>) {
      company = json['company'] as Map<String, dynamic>;
    }

    Map<String, dynamic> addressMap = {};
    if (json['address'] is Map<String, dynamic>) {
      addressMap = json['address'] as Map<String, dynamic>;
    }

    return UserProfile(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      username: json['username']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      birthDate: json['birthDate']?.toString() ?? '',
      bloodGroup: json['bloodGroup']?.toString() ?? '',
      department: company['department']?.toString() ?? '',
      companyName: company['name']?.toString() ?? '',
      companyTitle: company['title']?.toString() ?? '',
      address: addressMap['address']?.toString() ?? '',
      city: addressMap['city']?.toString() ?? '',
      state: addressMap['state']?.toString() ?? '',
      country: addressMap['country']?.toString() ?? '',
      role: json['role']?.toString() ?? 'Khách hàng',
    );
  }
}
