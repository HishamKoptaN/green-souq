import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/products/domain/repo/products_repo.dart';
import 'package:green/features/products/domain/usecases/products_use_cases.dart';
import 'package:green/features/products/present/bloc/products_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockProductsRepo extends Mock implements ProductsRepo {}

void main() {
  late MockProductsRepo repo;
  late ProductsBloc bloc;

  setUp(() {
    repo = MockProductsRepo();
    when(() => repo.getProducts(any())).thenAnswer((_) async => const ExecuteGuard.success(data: []));
    when(() => repo.orderProduct(productId: any(named: 'productId'), quantity: any(named: 'quantity')))
        .thenAnswer((_) async => const ExecuteGuard.success(data: null));
    bloc = ProductsBloc(ProductsUseCases(repo));
  });

  tearDown(() async {
    await bloc.close();
  });

  test('orderProduct returns true after API success', () async {
    bloc.add(const ProductsEvent.load(userId: 1));
    await bloc.stream.firstWhere((s) => s.maybeWhen(loaded: (_, _) => true, orElse: () => false));

    final ordered = await bloc.orderProduct(productId: 9, quantity: 3);

    expect(ordered, isTrue);
    verify(() => repo.orderProduct(productId: 9, quantity: 3)).called(1);
  });
}
