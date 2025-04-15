class Cardetails {
  String? name;
  String? price;
  String? image;
  String? logo;
  String? fuelCapacity;
  String? ratings;

  Cardetails({
    this.name,
    this.price,
    this.image,
    this.logo,
    this.fuelCapacity,
    this.ratings,
  });

  factory Cardetails.fromJson(Map<String, dynamic> json) {
    return Cardetails(
      name: json['name'],
      price: json['price'],
      image: json['image'],
      logo: json['logo'],
      fuelCapacity: json['fuelCapacity'],
      ratings: json['ratings'],
    );
  }
}
