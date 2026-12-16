import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:green/features/drawer/widgets/products_tile.dart';
import 'package:green/features/products/present/view/products_coming_soon_view.dart';

void main() {
  testWidgets('tapping products tile opens the products route', (tester) async {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            return Scaffold(
              drawer: Drawer(
                child: Column(
                  children: [
                    const ProductsTile(),
                  ],
                ),
              ),
              body: const Center(child: Text('home-page')),
            );
          },
        ),
        GoRoute(
          path: '/${ProductsComingSoonView.routeName}',
          builder: (context, state) {
            return const Scaffold(
              body: Center(child: Text('products-page')),
            );
          },
        ),
      ],
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) {
          return MaterialApp.router(routerConfig: router);
        },
      ),
    );

    final scaffold = tester.state<ScaffoldState>(find.byType(Scaffold));
    scaffold.openDrawer();
    await tester.pumpAndSettle();

    expect(find.text('المنتجات'), findsOneWidget);
    await tester.tap(find.text('المنتجات'));
    await tester.pumpAndSettle();

    expect(find.text('products-page'), findsOneWidget);
    expect(find.text('home-page'), findsNothing);
  });
}
