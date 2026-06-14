import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class KeywordService {
  Future<List<String>> getKeywordsForAsset(Session session, int assetId) async {
    final links = await AssetKeyword.db.find(
      session,
      where: (t) => t.assetId.equals(assetId),
    );
    if (links.isEmpty) return [];

    final keywordIds = links.map((l) => l.keywordId).toSet();
    final keywords = await Keyword.db.find(
      session,
      where: (t) => t.id.inSet(keywordIds),
    );
    return keywords.map((k) => k.value).toList()..sort();
  }

  Future<void> setKeywordsForAsset(
    Session session,
    int assetId,
    List<String> keywordValues,
  ) async {
    final normalized = keywordValues
        .map((k) => k.trim().toLowerCase())
        .where((k) => k.isNotEmpty)
        .toSet()
        .toList();

    await AssetKeyword.db.deleteWhere(
      session,
      where: (t) => t.assetId.equals(assetId),
    );

    for (final value in normalized) {
      var keyword = await Keyword.db.findFirstRow(
        session,
        where: (t) => t.value.equals(value),
      );
      keyword ??= await Keyword.db.insertRow(
        session,
        Keyword(value: value, createdAt: DateTime.now()),
      );

      await AssetKeyword.db.insertRow(
        session,
        AssetKeyword(assetId: assetId, keywordId: keyword.id!),
      );
    }
  }
}
