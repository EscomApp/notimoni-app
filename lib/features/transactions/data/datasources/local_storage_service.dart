import 'package:hive_flutter/hive_flutter.dart';

abstract final class LocalStorageService {
  static const _transactions = 'transactions_box';
  static const _planned = 'planned_transactions_box';
  static const _categories = 'categories_box';
  static const _categoryKeywords = 'category_keywords_box';

  static Future<void> init() async {
    await Hive.openBox<Map>(_transactions);
    await Hive.openBox<Map>(_planned);
    await Hive.openBox<String>(_categories);
    await Hive.openBox<List>(_categoryKeywords);
    final categoryBox = Hive.box<String>(_categories);
    if (categoryBox.isEmpty) {
      await categoryBox.addAll([
        'Alimentation',
        'Transport',
        'Salaire',
        'Business',
      ]);
    }
    final keywordBox = Hive.box<List>(_categoryKeywords);
    if (keywordBox.isEmpty) {
      await keywordBox.put('Alimentation', ['garba', 'restaurant', 'manger']);
      await keywordBox.put('Transport', ['taxi', 'bus', 'uber']);
      await keywordBox.put('Salaire', ['salaire', 'payement', 'recu']);
      await keywordBox.put('Business', ['vente', 'client', 'benefice']);
    }
  }

  static Box<Map> transactionBox() => Hive.box<Map>(_transactions);
  static Box<Map> plannedBox() => Hive.box<Map>(_planned);
  static Box<String> categoriesBox() => Hive.box<String>(_categories);
  static Box<List> categoryKeywordsBox() => Hive.box<List>(_categoryKeywords);
}
