import 'package:supabase_flutter/supabase_flutter.dart';

class ProductTable {
  final Supabase supabase = Supabase.instance;

  Future<void> addProductTable(
    int categoryId,
    String userId,
    String name,
    String image,
    String description,
    num price,
    int count,
    bool isActive,
  ) async {
    try {
      await supabase.client.from('product').insert({
        'category_id': categoryId,
        'user_id': userId,
        'name': name,
        'image': image,
        'description': description,
        'price': price,
        'count': count,
        'is_active': isActive,
      });
    } catch (e) {
      return;
    }
  }
}
