class HealthCard {
  final String deviceId;
  final String fullName;
  final int age;
  final String gender;
  final String bloodGroup;
  final String emergencyContact;

  HealthCard({
    required this.deviceId,
    required this.fullName,
    required this.age,
    required this.gender,
    required this.bloodGroup,
    required this.emergencyContact,
  });

  Map<String, dynamic> toMap() {
    return {
      'deviceId': deviceId,
      'fullName': fullName,
      'age': age,
      'gender': gender,
      'bloodGroup': bloodGroup,
      'emergencyContact': emergencyContact,
    };
  }

  factory HealthCard.fromMap(Map<String, dynamic> map) {
    return HealthCard(
      deviceId: map['deviceId'],
      fullName: map['fullName'],
      age: map['age'],
      gender: map['gender'],
      bloodGroup: map['bloodGroup'],
      emergencyContact: map['emergencyContact'],
    );
  }
}
