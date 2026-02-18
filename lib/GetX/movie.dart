import 'package:get/get.dart';

class Movie {
  var name ="yeh jawani hai dewaani".obs;
  var ticket=300.obs;
}

class MovieObs{
  String? name;
  int? ticket;

  MovieObs({
    required this.name,
    required this.ticket
  });
}