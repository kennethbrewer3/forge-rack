import 'dart:io';

import 'package:serverpod/serverpod.dart';

import 'asset_service.dart';
import 'background_job_service.dart';
import 'category_service.dart';
import 'compression_service.dart';
import 'file_storage_service.dart';
import 'keyword_service.dart';
import 'preview_generation_service.dart';
import 'search_service.dart';

/// Central registry for backend services.
class AppServices {
  AppServices._({
    required this.storage,
    required this.keywordService,
    required this.categoryService,
    required this.assetService,
    required this.searchService,
    required this.previewService,
    required this.compressionService,
    required this.backgroundJobService,
  });

  static AppServices? _instance;

  final FileStorageService storage;
  final KeywordService keywordService;
  final CategoryService categoryService;
  final AssetService assetService;
  final SearchService searchService;
  final PreviewGenerationService previewService;
  final CompressionService compressionService;
  final BackgroundJobService backgroundJobService;

  static AppServices get instance {
    final services = _instance;
    if (services == null) {
      throw StateError('AppServices not initialized');
    }
    return services;
  }

  static void initialize(Serverpod pod) {
    final storagePath = Platform.environment['ASSET_STORAGE_PATH'] ??
        Directory('data/assets').absolute.path;
    final storage = FileStorageService(rootPath: storagePath);
    Directory(storagePath).createSync(recursive: true);

    final keywordService = KeywordService();
    final categoryService = CategoryService();
    final assetService = AssetService(
      storage: storage,
      categoryService: categoryService,
      keywordService: keywordService,
    );
    final searchService = SearchService(
      categoryService: categoryService,
      keywordService: keywordService,
    );
    final previewService = PreviewGenerationService(storage: storage);
    final compressionService = CompressionService(storage: storage);
    final backgroundJobService = BackgroundJobService(
      previewService: previewService,
      compressionService: compressionService,
    );

    _instance = AppServices._(
      storage: storage,
      keywordService: keywordService,
      categoryService: categoryService,
      assetService: assetService,
      searchService: searchService,
      previewService: previewService,
      compressionService: compressionService,
      backgroundJobService: backgroundJobService,
    );
  }
}
