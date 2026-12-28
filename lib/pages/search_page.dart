import 'package:material_ui/material_ui.dart';
import 'package:foodapp/models/product.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();
  late final double maxPrice = productsList.fold<double>(
    0,
    (max, p) => p.price > max ? p.price.toDouble() : max,
  );
  late RangeValues priceRange = RangeValues(0, maxPrice);
  final FocusNode _focusNode = FocusNode();

  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _openFilters() {
    _focusNode.unfocus();
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'PRICE: ${priceRange.start.round()}-${priceRange.end.round()}',
                    ),
                    RangeSlider(
                      values: priceRange,
                      min: 0,
                      max: maxPrice,
                      onChanged: (values) {
                        setState(() => priceRange = values);
                        setSheetState(() {});
                      },
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() => priceRange = RangeValues(0, maxPrice));
                        setSheetState(() {});
                      },
                      child: const Text('reset'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = productsList.where((p) {
      final matchSearch = p.name.toLowerCase().contains(searchQuery);
      final matchesPrice =
          p.price >= priceRange.start && p.price <= priceRange.end;
      return matchesPrice && matchSearch;
    }).toList();

    if (searchQuery.isNotEmpty) {
      filteredProducts.sort((a, b) {
        final aStartsWith = a.name.toLowerCase().startsWith(searchQuery);
        final bStartsWith = b.name.toLowerCase().startsWith(searchQuery);

        if (aStartsWith && !bStartsWith) return -1;
        if (!aStartsWith && bStartsWith) return 1;

        return 0;
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BackButton(onPressed: () => Navigator.pop(context)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: searchController,
                      focusNode: _focusNode,
                      autofocus: true,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.trim().toLowerCase();
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search products...',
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
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: _openFilters,
            ),
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(child: Text('No products found'))
                  : ListView.separated(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];

                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Product selected!'),
                                ),
                              );
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 10,
                              children: [
                                Text(product.name),
                                Text('${product.price}'),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const Divider(thickness: 1, color: Colors.grey),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
