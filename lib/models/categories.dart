import 'product.dart';

class Categories {
  final int id;
  final String name;
  final String imgpath;
  final List<Product> categoryProduct;
  Categories({
    required this.id,
    required this.name,
    required this.imgpath,
    required this.categoryProduct,
  });
}

List<Categories> categoriesList = [
  Categories(
    id: 1,
    name: 'non-veg',
    imgpath: 'assets/images/img1.png',
    categoryProduct: nonVegProducts,
  ),
  Categories(
    id: 2,
    name: 'veg',
    imgpath: 'assets/images/img2.png',
    categoryProduct: vegProducts,
  ),
  Categories(
    id: 3,
    name: 'chinese',
    imgpath: 'assets/images/img3.png',
    categoryProduct: chineseProducts,
  ),
  Categories(
    id: 4,
    name: 'nepali',
    imgpath: 'assets/images/img4.png',
    categoryProduct: nepaliProducts,
  ),
  Categories(
    id: 5,
    name: 'desert',
    imgpath: 'assets/images/img5.png',
    categoryProduct: desertProducts,
  ),
];
