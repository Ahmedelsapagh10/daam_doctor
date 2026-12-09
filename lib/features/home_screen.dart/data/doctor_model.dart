class DoctorModel {
  final String id;
  final String name;
  final String address;
  final String specialty;
  final String clientPhone;

  DoctorModel({
    this.id = '',
    required this.name,
    required this.specialty,
    required this.address,
    required this.clientPhone,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json, String id) {
    return DoctorModel(
      id: id,
      name: json['name'],
      specialty: json['specialty'],
      address: json['address'],
      clientPhone: json['phone'],
    );
  }
}
