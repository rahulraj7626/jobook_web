import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:jobook_web/core/router/app_router.dart';
import 'package:jobook_web/features/legal/data/datasources/legal_local_data_source.dart';
import 'package:jobook_web/features/legal/data/repositories/legal_repository_impl.dart';
import 'package:jobook_web/features/legal/domain/repositories/legal_repository.dart';
import 'package:jobook_web/features/legal/domain/usecases/get_legal_document_usecase.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_bloc.dart';

/// Central GetIt service locator instance.
final GetIt getIt = GetIt.instance;

/// Registers all application dependencies centrally.
void configureDependencies({AssetBundle? assetBundle}) {
  if (getIt.isRegistered<AssetBundle>()) {
    return;
  }

  getIt.registerLazySingleton<AssetBundle>(() => assetBundle ?? rootBundle);

  getIt.registerLazySingleton<LegalLocalDataSource>(
    () => LegalLocalDataSourceImpl(getIt<AssetBundle>()),
  );

  getIt.registerLazySingleton<LegalRepository>(
    () => LegalRepositoryImpl(getIt<LegalLocalDataSource>()),
  );

  getIt.registerLazySingleton<GetLegalDocumentUseCase>(
    () => GetLegalDocumentUseCase(getIt<LegalRepository>()),
  );

  getIt.registerFactory<LegalBloc>(
    () => LegalBloc(getIt<GetLegalDocumentUseCase>()),
  );

  getIt.registerLazySingleton<AppRouter>(AppRouter.new);
}
