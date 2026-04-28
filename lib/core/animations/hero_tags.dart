class HeroTags {
  HeroTags._();

  // Property
  static String propertyImage(String id) => 'property_image_$id';
  static String propertyPrice(String id) => 'property_price_$id';
  static String propertyTitle(String id) => 'property_title_$id';

  // Deal
  static String dealImage(String id) => 'deal_image_$id';

  // Favourite
  static String favImage(String id) => 'fav_image_$id';

  // Listing
  static String listingImage(String id) => 'listing_image_$id';

  // Profile
  static const String profileAvatar = 'profile_avatar';

  // Chat
  static String chatAvatar(String id) => 'chat_avatar_$id';

  // Driver
  static String driverAvatar(String id) => 'driver_avatar_$id';

  // Cart
  static const String cartImage = 'cart_image';

  // Search
  static String searchImage(String id) => 'search_image_$id';
}
