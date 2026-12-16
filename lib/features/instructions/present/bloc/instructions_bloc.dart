import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../onboarding/data/datasources/onboarding_local_data_source.dart';
import '../../domain/entities/instruction_page_entity.dart';

part 'instructions_bloc.freezed.dart';
part 'instructions_event.dart';
part 'instructions_state.dart';

@singleton
class InstructionsBloc extends Bloc<InstructionsEvent, InstructionsState> {
  final List<InstructionPageEntity> pages;
  InstructionsBloc()
    : pages = _getInstructionPages(),
      super(
        .loaded(
          pages: _getInstructionPages(),
          currentPageIndex: 0,
          isLastPage: false,
        ),
      ) {
    on<InstructionsEvent>((event, emit) async {
      await event.whenOrNull(
        pageChanged: (pageIndex) {
          emit(
            .loaded(
              pages: pages,
              currentPageIndex: pageIndex,
              isLastPage: pageIndex == pages.length - 1,
            ),
          );
        },
      );
    });
  }

  static List<InstructionPageEntity> _getInstructionPages() {
    return OnboardingLocalDataSource.slides
        .map(
          (slide) => InstructionPageEntity(
            imagePath: slide.imagePath,
            englishImagePath: slide.englishImagePath,
            title: slide.title,
            description: slide.description,
          ),
        )
        .toList();
  }
}
