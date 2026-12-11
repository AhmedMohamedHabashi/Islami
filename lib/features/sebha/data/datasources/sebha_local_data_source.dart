import 'package:injectable/injectable.dart';
import 'package:islami/features/sebha/data/models/zekr_model.dart';

abstract class SebhaLocalDataSource {
  List<ZekrModel> getAzkar();
}

@LazySingleton(as: SebhaLocalDataSource)
class SebhaLocalDataSourceImpl implements SebhaLocalDataSource {
  static const List<String> _azkar = [
    'سبحان الله',
    'الحمد لله',
    'لا إله إلا الله',
    'الله أكبر',
  ];

  @override
  List<ZekrModel> getAzkar() {
    return _azkar.map((text) => ZekrModel(text: text)).toList();
  }
}
