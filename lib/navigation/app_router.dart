import 'package:flutter/material.dart';
import '../core/animations/page_transitions.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/home/filter_screen.dart';
import '../screens/home/search_screen.dart';
import '../screens/property/property_detail_screen.dart';
import '../screens/property/special_deals_screen.dart';
import '../screens/listing/listing_product_screen.dart';
import '../screens/listing/add_listing_step1_screen.dart';
import '../screens/listing/add_listing_step2_screen.dart';
import '../screens/listing/add_listing_step3_screen.dart';
import '../screens/listing/preview_listing_screen.dart';
import '../screens/listing/upload_photos_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/cart/checkout_screen.dart';
import '../screens/cart/payment_screen.dart';
import '../screens/favourites/favourites_screen.dart';
import '../screens/messages/messages_screen.dart';
import '../screens/messages/chat_detail_screen.dart';
import '../screens/messages/renter_messages_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/transactions_screen.dart';
import '../screens/profile/transport_history_screen.dart';
import '../screens/transport/transport_service_screen.dart';
import '../screens/transport/driver_list_screen.dart';
import '../screens/transport/driver_detail_screen.dart';
import '../models/property_model.dart';
import '../models/message_model.dart';
import '../models/driver_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String filter = '/filter';
  static const String search = '/search';
  static const String propertyDetail = '/property-detail';
  static const String specialDeals = '/special-deals';
  static const String listingProduct = '/listing-product';
  static const String addListingStep1 = '/add-listing-1';
  static const String addListingStep2 = '/add-listing-2';
  static const String addListingStep3 = '/add-listing-3';
  static const String previewListing = '/preview-listing';
  static const String uploadPhotos = '/upload-photos';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String payment = '/payment';
  static const String favourites = '/favourites';
  static const String messages = '/messages';
  static const String chatDetail = '/chat-detail';
  static const String renterMessages = '/renter-messages';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String transactions = '/transactions';
  static const String transportService = '/transport-service';
  static const String driverList = '/driver-list';
  static const String driverDetail = '/driver-detail';
  static const String transportHistory = '/transport-history';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return SlideRightRoute(page: const SplashScreen(), settings: settings);
      case welcome:
        return SlideRightRoute(page: const WelcomeScreen(), settings: settings);
      case login:
        return SlideRightRoute(page: const LoginScreen(), settings: settings);
      case signup:
        return SlideRightRoute(page: const SignupScreen(), settings: settings);
      case home:
        return SlideRightRoute(page: const HomeScreen(), settings: settings);
      case filter:
        return SlideRightRoute(page: const FilterScreen(), settings: settings);
      case search:
        return SlideRightRoute(page: const SearchScreen(), settings: settings);
      case propertyDetail:
        final property = settings.arguments as PropertyModel;
        return SlideRightRoute(page: PropertyDetailScreen(property: property), settings: settings);
      case specialDeals:
        return SlideRightRoute(page: const SpecialDealsScreen(), settings: settings);
      case listingProduct:
        return SlideRightRoute(page: const ListingProductScreen(), settings: settings);
      case addListingStep1:
        return SlideRightRoute(page: const AddListingStep1Screen(), settings: settings);
      case addListingStep2:
        return SlideRightRoute(page: const AddListingStep2Screen(), settings: settings);
      case addListingStep3:
        return SlideRightRoute(page: const AddListingStep3Screen(), settings: settings);
      case previewListing:
        return SlideRightRoute(page: const PreviewListingScreen(), settings: settings);
      case uploadPhotos:
        return SlideRightRoute(page: const UploadPhotosScreen(), settings: settings);
      case cart:
        return SlideRightRoute(page: const CartScreen(), settings: settings);
      case checkout:
        final property = settings.arguments as PropertyModel;
        return SlideRightRoute(page: CheckoutScreen(property: property), settings: settings);
      case payment:
        return SlideRightRoute(
          page: const PaymentScreen(),
          settings: settings,
        );
      case favourites:
        return SlideRightRoute(page: const FavouritesScreen(), settings: settings);
      case messages:
        return SlideRightRoute(page: const MessagesScreen(), settings: settings);
      case chatDetail:
        final message = settings.arguments as MessageModel;
        return SlideRightRoute(page: ChatDetailScreen(contact: message), settings: settings);
      case renterMessages:
        return SlideRightRoute(page: const RenterMessagesScreen(), settings: settings);
      case profile:
        return SlideRightRoute(page: const ProfileScreen(), settings: settings);
      case editProfile:
        return SlideRightRoute(page: const EditProfileScreen(), settings: settings);
      case transactions:
        return SlideRightRoute(page: const TransactionsScreen(), settings: settings);
      case transportHistory:
        return SlideRightRoute(page: const TransportHistoryScreen(), settings: settings);
      case transportService:
        return SlideRightRoute(page: const TransportServiceScreen(), settings: settings);
      case driverList:
        final args = settings.arguments as Map<String, dynamic>;
        return SlideRightRoute(
          page: DriverListScreen(
            title: args['title'] as String,
            drivers: args['drivers'] as List<DriverModel>,
          ),
          settings: settings,
        );
      case driverDetail:
        final driver = settings.arguments as DriverModel;
        return SlideRightRoute(page: DriverDetailScreen(driver: driver), settings: settings);
      default:
        return SlideRightRoute(page: const WelcomeScreen(), settings: settings);
    }
  }
}
