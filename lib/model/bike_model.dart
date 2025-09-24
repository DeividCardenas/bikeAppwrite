class BikeModel {
  final String id;
  final String bikeName;
  final String bikeDescription;
  final int engineDisplacement;
  final String bikeColor;
  final String bikeBrand;
  final String? createdAt;
  final String? updatedAt;

  BikeModel({
    required this.id,
    required this.bikeName,
    required this.bikeDescription,
    required this.engineDisplacement,
    required this.bikeColor,
    required this.bikeBrand,
    this.createdAt,
    this.updatedAt,
  });

  factory BikeModel.fromJson(Map<String, dynamic> json) {
    return BikeModel(
      id: json['\$id'],
      bikeName: json['bikeName'],
      bikeDescription: json['bikeDescription'],
      engineDisplacement: json['engineDisplacement'],
      bikeColor: json['bikeColor'],
      bikeBrand: json['bikeBrand'],
      createdAt: json['\$createdAt'],
      updatedAt: json['\$updatedAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    'bikeName': bikeName,
    'bikeDescription': bikeDescription,
    'engineDisplacement': engineDisplacement,
    'bikeColor': bikeColor,
    'bikeBrand': bikeBrand,
  };
}
