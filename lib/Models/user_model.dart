class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String type; // student or company
  final int age;
  final String? companyType;
  final String? faculty;
  final String? universityName;
  final int? idNumber;
  final String? photo;
  final String? cvBase64;
  final String? location;
  final bool? isOnline;
  final String? aboutMe;
  final List? certificates;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.type,
    required this.age,
    this.companyType,
    this.faculty,
    this.universityName,
    this.idNumber,
    this.photo,
    this.cvBase64,
    this.location,
    this.isOnline,
    this.aboutMe,
    this.certificates,
  });

  //  من JSON إلى Object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      type: json['type'] ?? '',
      age: (json['age'] ?? 0) is int
          ? json['age']
          : int.tryParse(json['age'].toString()) ?? 0,
      companyType: json['companyType'],
      faculty: json['faculty'],
      universityName: json['universityName'],
      idNumber: json['idNumber'] == null
          ? null
          : (json['idNumber'] is int
          ? json['idNumber']
          : int.tryParse(json['idNumber'].toString())),
      photo: json['photo']??'',
      cvBase64: json['cvBase64']??'',
      location: json['location']??'',
      isOnline: json['isOnline'] is bool ? json['isOnline'] : json['isOnline'] == 'true',
      aboutMe: json['aboutMe'],
      certificates: json['certificates'] is List ? json['certificates'] : [],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'type': type,
      'age': age,
      if (companyType != null) 'companyType': companyType,
      if (faculty != null) 'faculty': faculty,
      if (universityName != null) 'universityName': universityName,
      if (idNumber != null) 'idNumber': idNumber,
      if (photo != null) 'photo': photo,
      if (cvBase64 != null) 'cvBase64': cvBase64,
      if (location != null) 'location': location,
      if (isOnline != null) 'isOnline': isOnline,
      if (aboutMe != null) 'aboutMe': aboutMe,
      if (certificates != null) 'certificates': certificates,
    };
  }

}
