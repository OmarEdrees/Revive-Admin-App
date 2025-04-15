class CompanyModel {
  final String id;
  final String name;
  final String email;
  final String industry;

  CompanyModel(
      {required this.id,
      required this.name,
      required this.email,
      required this.industry});

  factory CompanyModel.fromJson(Map<String, dynamic> json) => CompanyModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        industry: json['industry'],
      );
  toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'industry': industry,
      };
}
