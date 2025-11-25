class Item {
  String imgPath;
  double price;
  String location;
  String name;

  Item({required this.imgPath, required this.price, required this.location, required this.name});


}

final List<Item> items = [
  Item(name:"product1", imgPath: "assets/imgs/4.jpeg", price: 12.99, location: "Sudan"),
  Item(name:"product2", imgPath: "assets/imgs/5.jpeg", price: 15.99, location: "KSA"),
  Item(name:"product3", imgPath: "assets/imgs/6.jpeg", price: 15.99, location: "UAE"),
  Item(name:"product4", imgPath: "assets/imgs/7.jpeg", price: 15.99, location: "Qatar"),
  Item(name:"product5", imgPath: "assets/imgs/8.jpeg", price: 15.99, location: "Bahrain"),
  Item(name:"product6", imgPath: "assets/imgs/9.jpeg", price: 85.99, location: "Oman"),
  Item(name:"product7", imgPath: "assets/imgs/10.jpeg", price: 95.99, location: "Kuwait"),
  Item(name:"product8", imgPath: "assets/imgs/11.jpeg", price: 15.99, location: "Jordan"),
  Item(name:"product9", imgPath: "assets/imgs/12.jpeg", price: 15.99, location: "Lebanon"),
  Item(name:"product10", imgPath: "assets/imgs/14.jpeg", price: 15.99, location: "Syria"),
  Item(name:"product11", imgPath: "assets/imgs/15.jpeg", price: 015.99, location: "Iraq"),
  Item(name:"product12", imgPath: "assets/imgs/16.jpeg", price: 65.99, location: "Sudan"),
  Item(name:"product13", imgPath: "assets/imgs/17.jpeg", price: 15.99, location: "Iran"),
  Item(name:"product14", imgPath: "assets/imgs/18.jpeg", price: 15.99, location: "Sudan"),
  Item(name:"product15", imgPath: "assets/imgs/19.jpeg", price: 15.99, location: "Yemen"),
  Item(name:"product16", imgPath: "assets/imgs/20.jpeg", price: 05.99, location: "Sudan"),
];
