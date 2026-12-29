import 'package:material_ui/material_ui.dart';
import 'package:foodapp/models/product.dart';
import 'package:foodapp/widgets/product_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();
  late final double maxPrice =
      (productsList.map((p) => p.price).reduce((a, b) => a > b ? a : b) / 10)
          .ceil() *
      10;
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
    RangeValues tempRange = priceRange;
    showModalBottomSheet(
      context: context,
      builder: (SheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'PRICE: Rs. ${tempRange.start.round()}-${tempRange.end.round()}',
                ),
                RangeSlider(
                  values: tempRange,
                  min: 0,
                  max: maxPrice,
                  divisions: (maxPrice / 10).round(),
                  onChanged: (values) {
                    setSheetState(() {
                      tempRange = values;
                    });
                  },
                ),
                FilledButton(
                  onPressed: () {
                    setState(() => priceRange = tempRange);
                    Navigator.pop(SheetContext);
                  },
                  child: const Text('ok'),
                ),
              ],
            ),
          ),
        ),
      ),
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
            if (priceRange.start > 0 || priceRange.end < maxPrice)
              Chip(
                label: Text(
                  'Rs.${priceRange.start.round()}-${priceRange.end.round()}',
                ),
                onDeleted: () {
                  setState(() {
                    priceRange = RangeValues(0, maxPrice);
                  });
                },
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
                          // replaced
                          child: ProductCard(
                            product: product,
                            style: ProductCardStyle.tile,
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
