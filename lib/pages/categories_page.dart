import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foodapp/models/categories.dart';
import 'package:foodapp/widgets/product_card.dart';

class CategoriesPage extends StatefulWidget {
  final bool fromviewall;
  final Categories? category;

  const CategoriesPage({super.key, this.fromviewall = false, this.category});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool showCategory = false;
  late Categories? currentCategory = widget.category;
  final TextEditingController searchController = TextEditingController();
  String categoryQuery = '';
  String productQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void selectCategory(Categories? category) {
    setState(() {
      currentCategory = category;
      productQuery = '';
      searchController.text = category == null ? categoryQuery : '';
    });
  }

  void updateSearch(String value) {
    setState(() {
      if (currentCategory == null) {
        categoryQuery = value.trim().toLowerCase();
      } else {
        productQuery = value.trim().toLowerCase();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final menuOpen = currentCategory != null;

    final filteredCategories = categoriesList.where((c) {
      return c.name.toLowerCase().contains(categoryQuery);
    }).toList();

    final filteredProducts =
        currentCategory?.categoryProduct.where((p) {
          return p.name.toLowerCase().contains(productQuery);
        }).toList() ??
        [];

    if (categoryQuery.isNotEmpty) {
      filteredCategories.sort((a, b) {
        final aStarts = a.name.toLowerCase().startsWith(categoryQuery);
        final bStarts = b.name.toLowerCase().startsWith(categoryQuery);
        if (aStarts && !bStarts) return -1;
        if (!aStarts && bStarts) return 1;
        return 0;
      });
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                if (widget.fromviewall)
                  BackButton(onPressed: () => Navigator.pop(context)),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: const Text(
                    'Categories',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  updateSearch(value);
                },
                decoration: InputDecoration(
                  hintText: menuOpen
                      ? 'Search ${currentCategory!.name} items'
                      : 'Search categories..',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            searchController.clear();
                            updateSearch('');
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            Expanded(
              child: SizedBox(
                // height: MediaQuery.of(context).size.height * 0.65,
                child: Stack(
                  children: [
                    // Original list
                    filteredCategories.isEmpty
                        ? const Center(child: Text('no items found'))
                        : ListView.separated(
                            physics: menuOpen
                                ? const NeverScrollableScrollPhysics()
                                : const ClampingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: filteredCategories.length,
                            itemBuilder: (context, index) {
                              final category = filteredCategories[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: InkWell(
                                  onTap: () => selectCategory(
                                    currentCategory?.id == category.id
                                        ? null
                                        : category,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    spacing: 10,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,

                                          border:
                                              currentCategory?.id == category.id
                                              ? BoxBorder.all(
                                                  color: Colors.green,
                                                  width: 5,
                                                )
                                              : BoxBorder.all(),
                                        ),
                                        child: ClipOval(
                                          child: Image.asset(
                                            category.imgpath,
                                            width:
                                                MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.15,
                                            height:
                                                MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.15,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      if (!menuOpen) Text(category.name),
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const Divider(thickness: 1, color: Colors.grey),
                          ),

                    // Overlay
                    if (menuOpen)
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          color: Colors.white,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  BackButton(
                                    onPressed: () => selectCategory(null),
                                  ),
                                  Text('Menu:${currentCategory!.name}'),
                                ],
                              ),
                              Expanded(
                                child: filteredProducts.isEmpty
                                    ? const Center(
                                        child: Text('No items found'),
                                      )
                                    : ListView.separated(
                                        scrollDirection: Axis.vertical,
                                        itemCount: filteredProducts.length,
                                        itemBuilder: (context, index) {
                                          final product =
                                              filteredProducts[index];
                                          return Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            // replaced
                                            child: ProductCard(
                                              product: product,
                                              style: ProductCardStyle.large,
                                              showAddButton: true,
                                            ),
                                          );
                                        },
                                        separatorBuilder: (context, index) =>
                                            const Divider(
                                              thickness: 1,
                                              color: Colors.grey,
                                            ),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
