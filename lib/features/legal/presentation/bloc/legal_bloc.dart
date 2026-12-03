import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/error/app_exception.dart';
import 'package:jobook_web/features/legal/domain/usecases/get_legal_document_usecase.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_event.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_state.dart';

/// BLoC responsible for loading and exposing legal documents.
class LegalBloc extends Bloc<LegalEvent, LegalState> {
  LegalBloc(this._getLegalDocument) : super(const LegalState()) {
    on<LegalDocumentRequested>(_onDocumentRequested);
  }

  final GetLegalDocumentUseCase _getLegalDocument;

  Future<void> _onDocumentRequested(
    LegalDocumentRequested event,
    Emitter<LegalState> emit,
  ) async {
    emit(
      state.copyWith(
        status: LegalStatus.loading,
        documentType: event.type,
        clearDocument: true,
        clearError: true,
      ),
    );

    try {
      final document = await _getLegalDocument(event.type);
      if (document.isEmpty) {
        emit(
          state.copyWith(
            status: LegalStatus.empty,
            documentType: event.type,
            document: document,
            clearError: true,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: LegalStatus.loaded,
          documentType: event.type,
          document: document,
          clearError: true,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: LegalStatus.error,
          documentType: event.type,
          clearDocument: true,
          errorMessage: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: LegalStatus.error,
          documentType: event.type,
          clearDocument: true,
          errorMessage: AppStrings.errorLoadingLegalDocument,
        ),
      );
    }
  }
}
