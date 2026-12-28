import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:foodapp/models/product.dart';
import 'package:foodapp/models/categories.dart';

import 'search_page.dart';
import 'categories_page.dart';
import 'deals_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 5.0,
          children: [
            FoodInput(),
            FoodCarouselSlider(),
            CategoriesSection(
              title: 'Categories',
              categoreiesList: categoriesList,
            ),
            DealsSection(title: 'Deals', productsList: productsList),
            RecommendationSection(
              title: 'Recommendation',
              productsList: productsList,
            ),
          ],
        ),
      ),
    );
  }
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

class FoodCarouselSlider extends StatefulWidget {
  const FoodCarouselSlider({super.key});

  @override
  State<FoodCarouselSlider> createState() => _FoodCarouselSliderState();
}

class _FoodCarouselSliderState extends State<FoodCarouselSlider> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 300,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          items: productsList.map((item) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                item.img,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            );
          }).toList(),
        ),

        Positioned(
          bottom: 15,
          child: Row(
            children: productsList.asMap().entries.map((entry) {
              return Container(
                width: currentIndex == entry.key ? 20 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: currentIndex == entry.key
                      ? Colors.green
                      : Colors.white.withValues(alpha: 0.6),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class DealsSection extends StatelessWidget {
  final String title;
  final List<Product> productsList;

  const DealsSection({
    super.key,
    required this.title,
    required this.productsList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (context) => DealPage()),
                );
              },
              child: const Text('View All'),
            ),
          ],
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: productsList.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Image.asset(
                    productsList[index].img,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  Text(productsList[index].name),
                  Text('Rs. ${productsList[index].price}'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CategoriesSection extends StatelessWidget {
  final String title;
  final List<Categories> categoreiesList;

  const CategoriesSection({
    super.key,
    required this.title,
    required this.categoreiesList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        const CategoriesPage(fromviewall: true),
                  ),
                );
              },
              child: const Text('View All'),
            ),
          ],
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: categoreiesList.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Image.asset(
                    categoreiesList[index].imgpath,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  Text(categoreiesList[index].name),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RecommendationSection extends StatelessWidget {
  final String title;
  final List<Product> productsList;
  const RecommendationSection({
    super.key,
    required this.title,
    required this.productsList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: productsList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return ProductItem(product: productsList[index]);
          },
        ),
      ],
    );
  }
}

class ProductItem extends StatelessWidget {
  final Product product;
  final double? width;
  final double? height;

  const ProductItem({
    super.key,
    required this.product,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print('${product.name} clicked');
      },
      child: SizedBox(
        width: width,
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(product.img, fit: BoxFit.cover),
              ),
            ),
            Text(product.name),
            Text('Rs. ${product.price}'),
            if (product.discount > 0) Text('${product.discount}% OFF'),
          ],
        ),
      ),
    );
  }
}

class FoodInput extends StatelessWidget {
  const FoodInput({super.key});
  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SearchPage()),
        );
      },
      decoration: InputDecoration(
        hintText: 'Search food...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
