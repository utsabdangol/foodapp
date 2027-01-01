import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/provider/shipping_provider.dart';
import 'package:foodapp/services/product_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ProductStorage.load();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ShippingProvider()..load()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SplashPage());
  }
}
