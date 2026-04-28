import 'package:shared_preferences/shared_preferences.dart';

class FavouriteService {
  static const String _favsKey = 'favourite_properties';

  static Future<List<String>> getFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favsKey) ?? [];
  }

  static Future<bool> isFavourite(String id) async {
    final favs = await getFavourites();
    return favs.contains(id);
  }

  static Future<void> toggleFavourite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favs = await getFavourites();
    
    if (favs.contains(id)) {
      favs.remove(id);
    } else {
      favs.add(id);
    }
    
    await prefs.setStringList(_favsKey, favs);
  }
}
