class Product {
  final int id;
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
    id: json['id'] as int,
    name: json['name'] as String,
    price: json['price'] as int,
    img: json['img'] as String,
    discount: json['discount'] as int? ?? 0,
    stock: json['stock'] as int,
  );

  Product copywith({int? stock}) => Product(
    id: id,
    name: name,
    price: price,
    img: img,
    discount: discount,
    stock: stock ?? this.stock,
  );
}

final List<Product> productsList = [
  Product(
    id: 1,
    name: 'Chicken',
    price: 600,
    img: 'assets/images/img1.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: 2,
    name: 'rice',
    price: 200,
    img: 'assets/images/img2.png',
    stock: 10,
  ),
  Product(
    id: 3,
    name: 'pasta',
    price: 500,
    img: 'assets/images/img3.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: 4,
    name: 'curry',
    price: 300,
    img: 'assets/images/img4.png',
    discount: 20,
    stock: 10,
  ),
  Product(
    id: 5,
    name: 'veg set',
    price: 200,
    img: 'assets/images/img5.png',
    discount: 20,
    stock: 10,
  ),
];
