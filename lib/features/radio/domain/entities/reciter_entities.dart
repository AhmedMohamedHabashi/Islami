class ReciterEntity {
  final int id;
  final String name;
  final List<MoshafEntity> moshaf;

  const ReciterEntity({
    required this.id,
    required this.name,
    required this.moshaf,
  });
}

class MoshafEntity {
  final int id;
  final String name;
  final String server;
  final List<int> surahList;

  const MoshafEntity({
    required this.id,
    required this.name,
    required this.server,
    required this.surahList,
  });
}
