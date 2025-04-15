class Carmodel {
  String? id;
  String? name;
  String? brand;
  String? image;
  String? owner;
  String? ownerImage;
  String? transmission;
  String? registered;
  String? fuleCapacity;
  String? seat;
  String? price;

  Carmodel(
      {this.id,
      this.name,
      this.brand,
      this.image,
      this.owner,
      this.ownerImage,
      this.transmission,
      this.registered,
      this.fuleCapacity,
      this.seat,
      this.price});

  Carmodel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    brand = json['brand'];
    image = json['image'];
    owner = json['owner'];
    ownerImage = json['ownerImage'];
    transmission = json['transmission'];
    registered = json['registered'];
    fuleCapacity = json['fuleCapacity'];
    seat = json['seat'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['brand'] = this.brand;
    data['image'] = this.image;
    data['owner'] = this.owner;
    data['ownerImage'] = this.ownerImage;
    data['transmission'] = this.transmission;
    data['registered'] = this.registered;
    data['fuleCapacity'] = this.fuleCapacity;
    data['seat'] = this.seat;
    data['price'] = this.price;
    return data;
  }
}
