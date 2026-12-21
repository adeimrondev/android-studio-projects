class ProfileRecord {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String location;
  final String imagePath;
  final String updatedAt;

  ProfileRecord({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.imagePath,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'location': location,
      'image_path': imagePath,
      'updated_at': updatedAt,
    };
  }

  factory ProfileRecord.fromMap(Map<String, dynamic> map) {
    return ProfileRecord(
      id: map['id'] as int?,
      name: (map['name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      phone: (map['phone'] ?? '') as String,
      location: (map['location'] ?? '') as String,
      imagePath: (map['image_path'] ?? '') as String,
      updatedAt: (map['updated_at'] ?? map['update_at'] ?? '') as String,
    );
  }
}