class Product {
  final String name;
  final int price;
  final String img;
  final int discount;

  Product({
    required this.name,
    required this.price,
    required this.img,
    this.discount = 0,
  });
}

final List<Product> productsList = [
  Product(
    name: 'Chicken',
    price: 200,
    img: 'assets/images/img1.png',
    discount: 20,
  ),
  Product(name: 'rice', price: 200, img: 'assets/images/img2.png'),
  Product(
    name: 'pasta',
    price: 200,
    img: 'assets/images/img3.png',
    discount: 20,
  ),
  Product(
    name: 'curry',
    price: 200,
    img: 'assets/images/img4.png',
    discount: 20,
  ),
  Product(
    name: 'veg set',
    price: 200,
    img: 'assets/images/img5.png',
    discount: 20,
  ),
];
