enum PropertyCategory { home, office, pg, shop }
enum ListingType { rent, sale }
enum PropertyType { apartments, duplex, villa }
enum BHKType { bhk1, bhk2, bhk3 }

class PropertyModel {
  final String id;
  final String title;
  final String description;
  final String location;
  final String address;
  final double price;
  final double? originalPrice;
  final double rating;
  final int imageCount;
  final List<String> imageUrls;
  final PropertyCategory category;
  final ListingType listingType;
  final PropertyType propertyType;
  final BHKType bhkType;
  final String ownerName;
  final String ownerAvatar;
  final int floorNo;
  final int guests;
  final int rooms;
  final int bathrooms;
  final int kitchens;
  final double discount;
  final bool isAvailable;
  final String availableSince;

  const PropertyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    this.address = '',
    required this.price,
    this.originalPrice,
    this.rating = 5.0,
    this.imageCount = 1,
    this.imageUrls = const [],
    this.category = PropertyCategory.home,
    this.listingType = ListingType.rent,
    this.propertyType = PropertyType.apartments,
    this.bhkType = BHKType.bhk2,
    this.ownerName = 'Owner',
    this.ownerAvatar = '',
    this.floorNo = 1,
    this.guests = 2,
    this.rooms = 2,
    this.bathrooms = 1,
    this.kitchens = 1,
    this.discount = 0,
    this.isAvailable = true,
    this.availableSince = 'Last 3 day',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'address': address,
      'price': price,
      'originalPrice': originalPrice,
      'rating': rating,
      'imageCount': imageCount,
      'imageUrls': imageUrls,
      'category': category.name,
      'listingType': listingType.name,
      'propertyType': propertyType.name,
      'bhkType': bhkType.name,
      'ownerName': ownerName,
      'ownerAvatar': ownerAvatar,
      'floorNo': floorNo,
      'guests': guests,
      'rooms': rooms,
      'bathrooms': bathrooms,
      'kitchens': kitchens,
      'discount': discount,
      'isAvailable': isAvailable,
      'availableSince': availableSince,
    };
  }

  factory PropertyModel.fromMap(Map<String, dynamic> map, String docId) {
    return PropertyModel(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      address: map['address'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      originalPrice: map['originalPrice'] != null ? map['originalPrice'].toDouble() : null,
      rating: (map['rating'] ?? 5.0).toDouble(),
      imageCount: map['imageCount'] ?? 1,
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      category: PropertyCategory.values.firstWhere(
        (e) => e.name == map['category'],
        orElse: () => PropertyCategory.home,
      ),
      listingType: ListingType.values.firstWhere(
        (e) => e.name == map['listingType'],
        orElse: () => ListingType.rent,
      ),
      propertyType: PropertyType.values.firstWhere(
        (e) => e.name == map['propertyType'],
        orElse: () => PropertyType.apartments,
      ),
      bhkType: BHKType.values.firstWhere(
        (e) => e.name == map['bhkType'],
        orElse: () => BHKType.bhk2,
      ),
      ownerName: map['ownerName'] ?? 'Owner',
      ownerAvatar: map['ownerAvatar'] ?? '',
      floorNo: map['floorNo'] ?? 1,
      guests: map['guests'] ?? 2,
      rooms: map['rooms'] ?? 2,
      bathrooms: map['bathrooms'] ?? 1,
      kitchens: map['kitchens'] ?? 1,
      discount: (map['discount'] ?? 0).toDouble(),
      isAvailable: map['isAvailable'] ?? true,
      availableSince: map['availableSince'] ?? 'Last 3 day',
    );
  }

  static List<PropertyModel> demoProperties = [
    // --- HOME (5) ---
    const PropertyModel(
      id: 'h1',
      title: 'Premium 3BHK Apartment',
      description: 'A luxurious south-facing apartment in the heart of Gulshan. Features 3 spacious bedrooms, modern attached baths, a large drawing & dining space, and a modular kitchen.',
      location: 'Gulshan-2, Dhaka',
      address: 'Road 45, Gulshan-2',
      price: 65000,
      originalPrice: 70000,
      rating: 4.8,
      imageCount: 5,
      imageUrls: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
      ],
      category: PropertyCategory.home,
      propertyType: PropertyType.apartments,
      bhkType: BHKType.bhk3,
      ownerName: 'Syed Rahman',
      floorNo: 6,
      rooms: 3,
      bathrooms: 3,
      discount: 7,
    ),
    const PropertyModel(
      id: 'h2',
      title: 'Modern Family Flat',
      description: 'Beautiful 2BHK flat available for rent in Bashundhara R/A. Close to NSU and IUB. The flat has ample natural light, a wide balcony, tiled floors, and a calm environment.',
      location: 'Bashundhara R/A, Dhaka',
      address: 'Block C, Bashundhara',
      price: 25000,
      rating: 4.6,
      imageCount: 3,
      imageUrls: [
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
        'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800',
      ],
      category: PropertyCategory.home,
      propertyType: PropertyType.apartments,
      bhkType: BHKType.bhk2,
      ownerName: 'Arman Hossain',
      floorNo: 3,
      rooms: 2,
      bathrooms: 2,
    ),
    const PropertyModel(
      id: 'h3',
      title: 'Luxury Duplex Villa',
      description: 'Stunning modern luxury duplex villa in Baridhara Diplomatic Zone. Features a private garden, rooftop terrace, 4 master bedrooms, servant quarters, and imported fittings.',
      location: 'Baridhara, Dhaka',
      address: 'Park Road, Baridhara',
      price: 180000,
      rating: 5.0,
      imageUrls: [
        'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
      ],
      category: PropertyCategory.home,
      propertyType: PropertyType.duplex,
      bhkType: BHKType.bhk3,
      ownerName: 'Chowdhury Mansions',
      rooms: 4,
      bathrooms: 5,
    ),
    const PropertyModel(
      id: 'h4',
      title: 'Cozy 1BHK Studio',
      description: 'Perfect for young professionals or couples. Located in Banani with modern amenities, rooftop access, and 24/7 security. Ready to move in.',
      location: 'Banani, Dhaka',
      address: 'Road 11, Banani',
      price: 15000,
      rating: 4.5,
      imageUrls: [
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
      ],
      category: PropertyCategory.home,
      propertyType: PropertyType.apartments,
      bhkType: BHKType.bhk1,
      ownerName: 'Tanvir Ahmed',
      floorNo: 2,
      rooms: 1,
      bathrooms: 1,
    ),
    const PropertyModel(
      id: 'h5',
      title: 'Spacious Suburban Home',
      description: 'Large 3BHK home located in Uttara Sector 4. Great neighborhood, quiet environment, close to parks and schools. Includes covered parking.',
      location: 'Uttara, Dhaka',
      address: 'Sector 4, Uttara',
      price: 35000,
      originalPrice: 40000,
      discount: 12,
      rating: 4.7,
      imageUrls: [
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
      ],
      category: PropertyCategory.home,
      propertyType: PropertyType.apartments,
      bhkType: BHKType.bhk3,
      ownerName: 'Nasrin Akter',
      floorNo: 4,
      rooms: 3,
      bathrooms: 3,
    ),

    // --- OFFICE (5) ---
    const PropertyModel(
      id: 'o1',
      title: 'Corporate Office Floor',
      description: 'Fully furnished premium commercial office space on Banani Model Town main road. High-speed elevators, central AC, modern interior.',
      location: 'Banani, Dhaka',
      address: 'Kemal Ataturk Avenue',
      price: 120000,
      originalPrice: 150000,
      rating: 4.9,
      imageUrls: [
        'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
        'https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=800',
      ],
      category: PropertyCategory.office,
      ownerName: 'Navana Real Estate',
      discount: 20,
      floorNo: 4,
    ),
    const PropertyModel(
      id: 'o2',
      title: 'Startup Co-working Space',
      description: 'Vibrant co-working space perfect for startups in Dhanmondi. Includes high-speed internet, meeting rooms, and complimentary coffee.',
      location: 'Dhanmondi, Dhaka',
      address: 'Satmasjid Road',
      price: 50000,
      rating: 4.6,
      imageUrls: [
        'https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=800',
      ],
      category: PropertyCategory.office,
      ownerName: 'TechHub Spaces',
      floorNo: 2,
    ),
    const PropertyModel(
      id: 'o3',
      title: 'Executive Suite',
      description: 'Private executive office suite in Gulshan-1. Premium finish, grand reception area, and dedicated parking.',
      location: 'Gulshan-1, Dhaka',
      address: 'Gulshan Avenue',
      price: 85000,
      rating: 4.8,
      imageUrls: [
        'https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=800',
      ],
      category: PropertyCategory.office,
      ownerName: 'Elite Commercials',
      floorNo: 8,
    ),
    const PropertyModel(
      id: 'o4',
      title: 'Minimalist Studio Office',
      description: 'Small but functional office space in Mohakhali DOHS. Ideal for agencies or consultancy firms. Very peaceful area.',
      location: 'Mohakhali DOHS',
      address: 'Road 2',
      price: 30000,
      rating: 4.4,
      imageUrls: [
        'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
      ],
      category: PropertyCategory.office,
      ownerName: 'DOHS Properties',
      floorNo: 1,
    ),
    const PropertyModel(
      id: 'o5',
      title: 'Open Plan Commercial Space',
      description: 'Large open-plan commercial space ready for custom fit-out in Motijheel. Perfect for banks or large corporate headquarters.',
      location: 'Motijheel, Dhaka',
      address: 'Dilkusha C/A',
      price: 250000,
      originalPrice: 280000,
      discount: 10,
      rating: 4.5,
      imageUrls: [
        'https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=800',
      ],
      category: PropertyCategory.office,
      ownerName: 'City Center Holdings',
      floorNo: 12,
    ),

    // --- P.G. (5) ---
    const PropertyModel(
      id: 'p1',
      title: 'Executive Bachelor P.G.',
      description: 'Fully furnished VIP bachelor or student accommodation in Dhanmondi. 3 times meal, high-speed WiFi, daily room cleaning.',
      location: 'Dhanmondi, Dhaka',
      address: 'Road 27, Dhanmondi',
      price: 8500,
      rating: 4.5,
      imageUrls: [
        'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=800',
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
      ],
      category: PropertyCategory.pg,
      ownerName: 'Comfort Hostel Hub',
    ),
    const PropertyModel(
      id: 'p2',
      title: 'Female Student Hostel',
      description: 'Highly secure female student hostel near Farmgate. Includes meals, attached washrooms, and strict security.',
      location: 'Farmgate, Dhaka',
      address: 'Indira Road',
      price: 6500,
      rating: 4.3,
      imageUrls: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
      ],
      category: PropertyCategory.pg,
      ownerName: 'Safe Haven P.G.',
    ),
    const PropertyModel(
      id: 'p3',
      title: 'Premium Co-living Space',
      description: 'Modern co-living space in Bashundhara R/A for NSU/IUB students. AC rooms, gym access, and recreation area.',
      location: 'Bashundhara R/A',
      address: 'Block F',
      price: 12000,
      originalPrice: 14000,
      discount: 14,
      rating: 4.8,
      imageUrls: [
        'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=800',
      ],
      category: PropertyCategory.pg,
      ownerName: 'Student Nest',
    ),
    const PropertyModel(
      id: 'p4',
      title: 'Standard Boys Hostel',
      description: 'Budget-friendly boys hostel in Mirpur 10. Neat and clean environment, WiFi, and two meals included.',
      location: 'Mirpur 10, Dhaka',
      address: 'Section 10',
      price: 4500,
      rating: 4.0,
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
      ],
      category: PropertyCategory.pg,
      ownerName: 'Mirpur Dorms',
    ),
    const PropertyModel(
      id: 'p5',
      title: 'Working Women P.G.',
      description: 'Peaceful P.G. for working women in Mohakhali. Close to corporate offices. Includes all utilities and meals.',
      location: 'Mohakhali, Dhaka',
      address: 'Wireless Gate',
      price: 9000,
      rating: 4.6,
      imageUrls: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
      ],
      category: PropertyCategory.pg,
      ownerName: 'Mohakhali Homes',
    ),

    // --- SHOP (5) ---
    const PropertyModel(
      id: 's1',
      title: 'Commercial Shop Space',
      description: 'Excellent ground-floor commercial shop available at Uttara Sector 3. Best suited for fashion outlets or electronics showrooms.',
      location: 'Uttara Sector 3',
      address: 'Sonargaon Janapath Road',
      price: 45000,
      originalPrice: 50000,
      rating: 4.3,
      imageUrls: [
        'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
        'https://images.unsplash.com/photo-1528698827591-e19cef791f48?w=800',
      ],
      category: PropertyCategory.shop,
      ownerName: 'Zaman Enterprise',
      discount: 10,
    ),
    const PropertyModel(
      id: 's2',
      title: 'Shopping Mall Outlet',
      description: 'Premium shop space available inside Jamuna Future Park. High foot traffic, centralized AC, and great visibility.',
      location: 'Kuril, Dhaka',
      address: 'Jamuna Future Park',
      price: 80000,
      rating: 4.9,
      imageUrls: [
        'https://images.unsplash.com/photo-1528698827591-e19cef791f48?w=800',
      ],
      category: PropertyCategory.shop,
      ownerName: 'JFP Authority',
    ),
    const PropertyModel(
      id: 's3',
      title: 'Boutique Store Space',
      description: 'Cozy boutique store space in Banani 11. Perfect for designer clothing or cosmetics brand.',
      location: 'Banani, Dhaka',
      address: 'Road 11',
      price: 60000,
      rating: 4.7,
      imageUrls: [
        'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
      ],
      category: PropertyCategory.shop,
      ownerName: 'Banani Commercials',
    ),
    const PropertyModel(
      id: 's4',
      title: 'Corner Pharmacy Space',
      description: 'Ground floor corner shop space in Mirpur 1. Very prominent location, ideal for pharmacy or super shop.',
      location: 'Mirpur 1, Dhaka',
      address: 'Main Road',
      price: 35000,
      originalPrice: 40000,
      discount: 12,
      rating: 4.4,
      imageUrls: [
        'https://images.unsplash.com/photo-1528698827591-e19cef791f48?w=800',
      ],
      category: PropertyCategory.shop,
      ownerName: 'Rahim Properties',
    ),
    const PropertyModel(
      id: 's5',
      title: 'Food Court Kiosk',
      description: 'Small kiosk space available in a busy Dhanmondi food court. Great for fast food, juices, or dessert items.',
      location: 'Dhanmondi, Dhaka',
      address: 'Satmasjid Road',
      price: 20000,
      rating: 4.2,
      imageUrls: [
        'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
      ],
      category: PropertyCategory.shop,
      ownerName: 'Dhanmondi Eats',
    ),
  ];

  static List<PropertyModel> get homeProperties =>
      demoProperties.where((p) => p.category == PropertyCategory.home).toList();

  static List<PropertyModel> get officeProperties =>
      demoProperties.where((p) => p.category == PropertyCategory.office).toList();

  static List<PropertyModel> get pgProperties =>
      demoProperties.where((p) => p.category == PropertyCategory.pg).toList();

  static List<PropertyModel> get shopProperties =>
      demoProperties.where((p) => p.category == PropertyCategory.shop).toList();

  static List<PropertyModel> get dealProperties =>
      demoProperties.where((p) => p.discount > 0).toList();
}
