import 'package:injectable/injectable.dart';
import 'package:islami/features/sebha/data/models/zekr_model.dart';

abstract class SebhaLocalDataSource {
  List<ZekrModel> getAzkar();
}
@LazySingleton(as: SebhaLocalDataSource)
class SebhaLocalDataSourceImpl implements SebhaLocalDataSource {
  static const List<String> _azkar = <String>[
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
    'لا إله إلا الله',
  ];

  @override
  List<ZekrModel> getAzkar() {
    return _azkar.map((String text) => ZekrModel(text: text)).toList();
  }
}