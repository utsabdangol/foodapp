class Product {
  final String id;
  final String name;
  final int price;
  final String img;
  final int discount;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.img,
    this.discount = 0,
    required this.stock,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'img': img,
    'discount': discount,
    'stock': stock,
  };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'].toString(),
    name: json['name'] as String,
    price: json['price'] as int,
    img: json['img'] as String,
    discount: json['discount'] as int? ?? 0,
    stock: json['stock'] as int,
  );

  Product copyWith({int? stock}) => Product(
    id: id,
    name: name,
    price: price,
    img: img,
    discount: discount,
    stock: stock ?? this.stock,
  );

  bool get hasDiscount => discount > 0;
  int get discountedPrice => (price * (100 - discount) / 100).round();
}

final List<Product> nonVegProducts = [
  Product(
    id: '1',
    name: 'Grilled Chicken',
    price: 600,
    img: 'assets/images/img1.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: '2',
    name: 'Chicken Curry',
    price: 450,
    img: 'assets/images/img4.png',
    discount: 10,
    stock: 10,
  ),
  Product(
    id: '3',
    name: 'Mutton Sekuwa',
    price: 550,
    img: 'assets/images/img3.png',
    discount: 15,
    stock: 10,
  ),
  Product(
    id: '4',
    name: 'Fish Fry',
    price: 400,
    img: 'assets/images/img2.png',
    stock: 10,
  ),
  Product(
    id: '5',
    name: 'Buff Chhoila',
    price: 350,
    img: 'assets/images/img5.png',
    discount: 10,
    stock: 10,
  ),
];

final List<Product> vegProducts = [
  Product(
    id: '6',
    name: 'Paneer Tikka',
    price: 380,
    img: 'assets/images/img5.png',
    discount: 15,
    stock: 10,
  ),
  Product(
    id: '7',
    name: 'Veg Pulao',
    price: 220,
    img: 'assets/images/img2.png',
    stock: 10,
  ),
  Product(
    id: '8',
    name: 'Mix Veg Curry',
    price: 260,
    img: 'assets/images/img4.png',
    discount: 10,
    stock: 10,
  ),
  Product(
    id: '9',
    name: 'Mushroom Alfredo',
    price: 420,
    img: 'assets/images/img3.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: '10',
    name: 'Aloo Paratha',
    price: 180,
    img: 'assets/images/img1.png',
    stock: 10,
  ),
];

final List<Product> chineseProducts = [
  Product(
    id: '11',
    name: 'Veg Chowmein',
    price: 240,
    img: 'assets/images/img3.png',
    discount: 10,
    stock: 10,
  ),
  Product(
    id: '12',
    name: 'Chicken Manchurian',
    price: 420,
    img: 'assets/images/img1.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: '13',
    name: 'Fried Rice',
    price: 230,
    img: 'assets/images/img2.png',
    stock: 10,
  ),
  Product(
    id: '14',
    name: 'Hot & Sour Soup',
    price: 190,
    img: 'assets/images/img4.png',
    stock: 10,
  ),
  Product(
    id: '15',
    name: 'Spring Rolls',
    price: 210,
    img: 'assets/images/img5.png',
    discount: 15,
    stock: 10,
  ),
];

final List<Product> nepaliProducts = [
  Product(
    id: '16',
    name: 'Dal Bhat Set',
    price: 320,
    img: 'assets/images/img2.png',
    discount: 10,
    stock: 10,
  ),
  Product(
    id: '17',
    name: 'Chicken Momo',
    price: 200,
    img: 'assets/images/img5.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: '18',
    name: 'Thukpa',
    price: 250,
    img: 'assets/images/img4.png',
    stock: 10,
  ),
  Product(
    id: '19',
    name: 'Newari Khaja Set',
    price: 480,
    img: 'assets/images/img1.png',
    discount: 15,
    stock: 10,
  ),
  Product(
    id: '20',
    name: 'Chatamari',
    price: 180,
    img: 'assets/images/img3.png',
    stock: 10,
  ),
];

final List<Product> desertProducts = [
  Product(
    id: '21',
    name: 'Gulab Jamun',
    price: 150,
    img: 'assets/images/img4.png',
    stock: 10,
  ),
  Product(
    id: '22',
    name: 'Chocolate Brownie',
    price: 260,
    img: 'assets/images/img3.png',
    discount: 15,
    stock: 10,
  ),
  Product(
    id: '23',
    name: 'Rasmalai',
    price: 180,
    img: 'assets/images/img2.png',
    stock: 10,
  ),
  Product(
    id: '24',
    name: 'Vanilla Ice Cream',
    price: 160,
    img: 'assets/images/img5.png',
    discount: 10,
    stock: 10,
  ),
  Product(
    id: '25',
    name: 'Juju Dhau',
    price: 140,
    img: 'assets/images/img1.png',
    stock: 10,
  ),
];

final List<Product> productsList = [
  ...nonVegProducts,
  ...vegProducts,
  ...chineseProducts,
  ...nepaliProducts,
  ...desertProducts,
];
