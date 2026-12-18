import 'package:bloc_test/bloc_test.dart';
import 'package:error_handler/error_handler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/features/auctions/domain/entities/auction_entity.dart';
import 'package:green/features/auctions/domain/usecases/auctions_use_cases.dart';
import 'package:green/features/auctions/present/bloc/auctions_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockAuctionsUseCases extends Mock implements AuctionsUseCases {}

void main() {
  late MockAuctionsUseCases useCases;
  const auction = AuctionEntity(
    id: 1,
    ownerId: 'u1',
    title: 'طماطم',
    description: 'محصول طازج',
    startPrice: 100,
    currentPrice: 120,
    status: 'open',
  );

  setUp(() {
    useCases = MockAuctionsUseCases();
  });

  blocTest<AuctionsCubit, AuctionsState>(
    'load emits loaded auctions',
    build: () {
      when(() => useCases.getAuctions())
          .thenAnswer((_) async => .success(data: const [auction]));
      return AuctionsCubit(useCases);
    },
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state, isA<AuctionsLoaded>());
      expect((cubit.state as AuctionsLoaded).auctions, [auction]);
    },
  );

  blocTest<AuctionsCubit, AuctionsState>(
    'createAuction reloads list on success',
    build: () {
      when(() => useCases.createAuction(
            title: any(named: 'title'),
            description: any(named: 'description'),
            startPrice: any(named: 'startPrice'),
            endsAt: any(named: 'endsAt'),
          )).thenAnswer((_) async => const .success(data: null));
      when(() => useCases.getAuctions())
          .thenAnswer((_) async => .success(data: const [auction]));
      return AuctionsCubit(useCases);
    },
    act: (cubit) => cubit.createAuction(
      title: 'طماطم', description: 'محصول', startPrice: 100),
    verify: (_) {
      verify(() => useCases.createAuction(
            title: 'طماطم', description: 'محصول', startPrice: 100, endsAt: null)).called(1);
      verify(() => useCases.getAuctions()).called(1);
    },
  );

  blocTest<AuctionsCubit, AuctionsState>(
    'closeAuction reloads list on success',
    build: () {
      when(() => useCases.closeAuction(1)).thenAnswer((_) async => const .success(data: null));
      when(() => useCases.getAuctions())
          .thenAnswer((_) async => .success(data: const [auction]));
      return AuctionsCubit(useCases);
    },
    act: (cubit) => cubit.closeAuction(1),
    verify: (_) {
      verify(() => useCases.closeAuction(1)).called(1);
      verify(() => useCases.getAuctions()).called(1);
    },
  );
}
