class User{
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final String addressSuiteAndStreet;
  final String lat;
  final String lng;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.addressSuiteAndStreet,
    required this.lat,
    required this.lng,
  });

factory User.fromJson(Map<String,dynamic> json){
  return User(
    id:json['id']??0,
    name:json['name']??'No Name',
    username:json['uisername']??'No Username',
    email: json['email'] ?? 'No Email',
      phone: json['phone'] ?? 'No Phone',
      website: json['website'] ?? 'No Website',
      companyName: json['company']?['name'] ?? 'No Company',
      addressSuiteAndStreet: '${json['address']?['suite'] ?? ''}, ${json['address']?['street'] ?? ''}',
      lat: json['address']?['geo']?['lat'] ?? '0.0',
      lng: json['address']?['geo']?['lng'] ?? '0.0',
    );
  }
}