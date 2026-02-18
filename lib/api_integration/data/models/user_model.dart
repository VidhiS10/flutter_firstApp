class UserModel{

  int? id;
  String? name;
  String? username;
  String? email;
  String? phone;
  String? website;
  Address? address;
  Company? company;

  //constructor
  UserModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.website,
    this.company,
    this.phone,
    this.address
  });

  //used to convert json map to dart object.
  //used to receive data
  UserModel.fromJson(dynamic json){
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    phone = json['phone'];
    website = json['website'];
    //call object
    address = json['address'] != null ? Address.fromJson(json['address']) : null;
    company = json['company'] != null ? Company.fromJson(json['company']) : null;
  }


  //used to convert dart object to json map
  //used to send data
  Map<String, dynamic> toJson(){
    return{
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phone' : phone,
      'website': website,
      'address' : address?.toJson(),
      'company' : company?.toJson(),
    };
  }
}

class Address{
  String? street;
  String? suite;
  String? city;
  String? zipcode;
  Geo? geo;

  Address({
    this.street,
    this.city,
    this.suite,
    this.zipcode,
    this.geo
  });

  Address.fromJson(dynamic json){
    street = json['street'];
    city = json['city'];
    suite = json['suite'];
    zipcode = json['zipcode'];
    geo = json['geo'] != null ? Geo.fromJson(json['geo']) : null;
  }

  Map<String, dynamic> toJson(){
    return{
      'street' : street,
      'suite' : suite,
      'city' : city,
      'zipcode' : zipcode,
      'geo' : geo?.toJson()

    };
  }
}

class Geo {
  String? lat;
  String? lng;

  Geo({
    this.lat,
    this.lng
  });

  Geo.fromJson(dynamic json){
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson(){
    return{
      'lat': lat,
      'lng': lng
    };
  }
}

class Company{
  String? name;
  String? catchPhrase;
  String? bs;

  Company({
    this.name,
    this.catchPhrase,
    this.bs
  });

  Company.fromJson(dynamic json){
    name= json['name'];
    catchPhrase= json['catchPhrase'];
    bs= json['bs'];
  }

  Map<String, dynamic> toJson(){
    return{
      'name': name,
      'catchPhrase': catchPhrase,
      'bs': bs
    };
  }
}