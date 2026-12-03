import 'package:injectable/injectable.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/utils/helpers/error_handler.dart';
import 'package:islami/features/azkar/domain/entities/azkar_entity.dart';
import 'package:islami/features/time/data/datasources/azkar_remote_data_source.dart';
import 'package:islami/features/time/data/models/azkar_category_model.dart';
import 'package:islami/features/time/domain/entities/azkar_category_entity.dart';
import 'package:islami/features/time/domain/repositories/azkar_repository.dart';

@LazySingleton(as: AzkarRepository)
class AzkarRepositoryImpl implements AzkarRepository {
  final AzkarRemoteDataSource remoteDataSource;

  static const Map<String, String> _categoryIconsMap = {
    'الصباح': AppAssets.morningazkar,
    'المساء': AppAssets.eveningazkar,
    'الاستيقاظ': AppAssets.wakeupAzkar,
    'الآذان': AppAssets.azkarAzan,
    'السلام من الصلاة': AppAssets.azkarAfterPrayer,
    'النوم': AppAssets.sleepAzkar,
    'قبل الوضوء': AppAssets.azkarBeforeWudu,
    'بعد الفراغ من الوضوء': AppAssets.azkarAfterWudu,
    'الخروج من المنزل': AppAssets.azkarLeavingHome,
    'دخول المنزل': AppAssets.azkarEnteringHome,
    'نزول المطر': AppAssets.azkarRain,
    'السلام من الوتر': AppAssets.azkarWitr,
    'الرجوع من السفر': AppAssets.azkarReturnTravel,
    'المشعر الحرام': AppAssets.azkarMasharHaram,
  };

  AzkarRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<AzkarCategoryEntity>> getAzkarCategories() {
    return ErrorHandler.handleErrors(() async {
      final zekrModels = await remoteDataSource.fetchAllAzkar();

      final Map<String, AzkarCategoryModel> uniqueCategories = {};

      for (var item in zekrModels) {
        final hasZekr = item.zekr.trim().isNotEmpty;
        final isAzkarCategory =
            item.category.contains('أذكار') || item.category.contains('ذكر');

        if (hasZekr &&
            isAzkarCategory &&
            !uniqueCategories.containsKey(item.category)) {
          uniqueCategories[item.category] = AzkarCategoryModel(
            title: item.category,
          );
        }
      }

      return uniqueCategories.values
          .map(
            (model) => AzkarCategoryEntity(
              title: model.title,
              iconPath: _getCategoryIcon(model.title),
            ),
          )
          .toList();
    });
  }

  @override
  Future<List<ZekrEntity>> getZkarsByCategory(String categoryName) {
    return ErrorHandler.handleErrors(() async {
      final zekrModels = await remoteDataSource.fetchAllAzkar();

      final filteredModels = zekrModels
          .where(
            (item) =>
                item.category == categoryName && item.zekr.trim().isNotEmpty,
          )
          .toList();

      return filteredModels.map((model) => model.toEntity()).toList();
    });
  }

  String _getCategoryIcon(String categoryName) {
    for (final entry in _categoryIconsMap.entries) {
      if (categoryName.contains(entry.key)) {
        return entry.value;
      }
    }
    return AppAssets.morningazkar;
  }
}
