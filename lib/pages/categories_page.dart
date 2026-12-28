import 'package:material_ui/material_ui.dart';
import 'package:foodapp/models/categories.dart';

class CategoriesPage extends StatefulWidget {
  final bool fromviewall;
  const CategoriesPage({super.key, this.fromviewall = false});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool showCategory = false;
  Categories? currentCategory = null;
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void selectCategory(Categories? category) {
    setState(() {
      currentCategory = category;
      searchController.clear();
      searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final menuOpen = currentCategory != null;
    final filteredCategories = categoriesList.where((c) {
      return menuOpen || c.name.toLowerCase().contains(searchQuery);
    }).toList();
    final filteredProducts =
        currentCategory?.categoryProduct.where((p) {
          return p.name.toLowerCase().contains(searchQuery);
        }).toList() ??
        [];
    if (searchQuery.isNotEmpty) {
      filteredCategories.sort((a, b) {
        final aStartsWith = a.name.toLowerCase().startsWith(searchQuery);
        final bStartsWith = b.name.toLowerCase().startsWith(searchQuery);

        if (aStartsWith && !bStartsWith) return -1;
        if (!aStartsWith && bStartsWith) return 1;

        return 0;
      });
    }
    return Scaffold(
      body: Column(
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
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: menuOpen
                    ? 'Search ${currentCategory!.name}'
                    : 'Search categries..',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchQuery = '';
                          });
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
                  ListView.separated(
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

                                  border: currentCategory?.id == category.id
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
                                        MediaQuery.of(context).size.width *
                                        0.15,
                                    height:
                                        MediaQuery.of(context).size.width *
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
                              child: ListView.separated(
                                scrollDirection: Axis.vertical,
                                itemCount: filteredProducts.length,
                                itemBuilder: (context, index) {
                                  final product = filteredProducts[index];
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: InkWell(
                                      onTap: () {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text("Category selected!"),
                                          ),
                                        );
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        spacing: 10,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            child: Image.asset(
                                              product.img,
                                              // width: 50,
                                              height: 250,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Text(product.name),
                                          Text('${product.price}'),
                                        ],
                                      ),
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
    );
  }
}
