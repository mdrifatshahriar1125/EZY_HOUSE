class DriverModel {
  final String id;
  final String name;
  final String phone;
  final String avatarUrl;
  final String transportType;
  final String address;
  final double charge;
  final List<DriverReview> reviews;

  const DriverModel({
    required this.id,
    required this.name,
    required this.phone,
    this.avatarUrl = '',
    required this.transportType,
    this.address = '',
    this.charge = 0,
    this.reviews = const [],
  });

  static const List<DriverModel> demoSmallPickup = [
    DriverModel(id: 'd1', name: 'Rahim Transport Service', phone: '017154763878', transportType: 'Small Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200'),
    DriverModel(id: 'd2', name: 'Mofizur Rahman', phone: '01935477878', transportType: 'Small Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200'),
    DriverModel(id: 'd3', name: 'Quick Movers BD', phone: '018915476878', transportType: 'Small Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200'),
    DriverModel(id: 'd4', name: 'Alamgir Hossain', phone: '01614763878', transportType: 'Small Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1519345182560-3f2917c472ef?w=200'),
    DriverModel(id: 'd5', name: 'Naimul Islam', phone: '01515463878', transportType: 'Small Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200'),
  ];

  static const List<DriverModel> demoVanGari = [
    DriverModel(
      id: 'v1',
      name: 'Kader Ali (Van)',
      phone: '01551547678',
      transportType: 'Van Gari',
      address: 'Mirpur-10, Circle',
      charge: 800,
      avatarUrl: 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200',
      reviews: [
        DriverReview(reviewer: 'Sadman Sakib', text: 'Very helpful person. He helped to load all the luggage safely.', rating: 5),
        DriverReview(reviewer: 'Nishat Tasnim', text: 'Arrived on time. The van was clean and spacious.', rating: 4),
        DriverReview(reviewer: 'Rafiqul Islam', text: 'Good service but charge is a bit high.', rating: 3),
      ],
    ),
    DriverModel(id: 'v2', name: 'Sobuj Vai', phone: '01715673874', transportType: 'Van Gari', avatarUrl: 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=200'),
    DriverModel(id: 'v3', name: 'Al Amin', phone: '01884767638', transportType: 'Van Gari', avatarUrl: 'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=200'),
    DriverModel(id: 'v4', name: 'Faruk Hossain', phone: '01715463878', transportType: 'Van Gari', avatarUrl: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=200'),
    DriverModel(id: 'v5', name: 'Jony Driver', phone: '01774762344', transportType: 'Van Gari', avatarUrl: 'https://images.unsplash.com/photo-1543610892-0b1f7e6d8ac1?w=200'),
  ];
  static const List<DriverModel> demoLargePickup = [
    DriverModel(id: 'lp1', name: 'Karim Movers', phone: '01712345678', transportType: 'Large Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1552058544-e2ebbb5fef67?w=200'),
    DriverModel(id: 'lp2', name: 'City Trucking', phone: '01912345679', transportType: 'Large Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1566492031523-87000af691df?w=200'),
    DriverModel(id: 'lp3', name: 'Heavy Load BD', phone: '01812345670', transportType: 'Large Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1504257432389-523431e1a18f?w=200'),
    DriverModel(id: 'lp4', name: 'Selim Transport', phone: '01612345671', transportType: 'Large Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1513910367299-bce8d8a0ebf6?w=200'),
    DriverModel(id: 'lp5', name: 'Mega Movers', phone: '01512345672', transportType: 'Large Pick-Up', avatarUrl: 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?w=200'),
  ];

  static const List<DriverModel> demoRickshaw = [
    DriverModel(id: 'r1', name: 'Rafiq (Rickshaw)', phone: '01700112233', transportType: 'Rickshaw', avatarUrl: 'https://images.unsplash.com/photo-1583195764036-6dc13101b0dc?w=200'),
    DriverModel(id: 'r2', name: 'Kamal Hossain', phone: '01900112244', transportType: 'Rickshaw', avatarUrl: 'https://images.unsplash.com/photo-1552374196-c4e7ffc6e126?w=200'),
    DriverModel(id: 'r3', name: 'Babul Vai', phone: '01800112255', transportType: 'Rickshaw', avatarUrl: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200'),
    DriverModel(id: 'r4', name: 'Shofiqur Rahman', phone: '01600112266', transportType: 'Rickshaw', avatarUrl: 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200'),
    DriverModel(id: 'r5', name: 'Tarek', phone: '01500112277', transportType: 'Rickshaw', avatarUrl: 'https://images.unsplash.com/photo-1581382575275-97901c2635b7?w=200'),
  ];

  static const List<DriverModel> demoCNG = [
    DriverModel(id: 'c1', name: 'Liton (C.N.G)', phone: '01722334455', transportType: 'C.N.G', avatarUrl: 'https://images.unsplash.com/photo-1463453091185-61582044d556?w=200'),
    DriverModel(id: 'c2', name: 'Arif', phone: '01922334466', transportType: 'C.N.G', avatarUrl: 'https://images.unsplash.com/photo-1508214751196-bfd1406ebbf0?w=200'),
    DriverModel(id: 'c3', name: 'Sujon', phone: '01822334477', transportType: 'C.N.G', avatarUrl: 'https://images.unsplash.com/photo-1528892952291-009c663ce843?w=200'),
    DriverModel(id: 'c4', name: 'Monir', phone: '01622334488', transportType: 'C.N.G', avatarUrl: 'https://images.unsplash.com/photo-1562159278-1253a58da141?w=200'),
    DriverModel(id: 'c5', name: 'Hasan C.N.G', phone: '01522334499', transportType: 'C.N.G', avatarUrl: 'https://images.unsplash.com/photo-1564564321837-a57b7070ac4f?w=200'),
  ];

  static const List<DriverModel> demoLaborer = [
    DriverModel(id: 'l1', name: 'Sabbir (Labor)', phone: '01733445566', transportType: 'Laborer', avatarUrl: 'https://images.unsplash.com/photo-1541577141970-eebc83ebe30e?w=200'),
    DriverModel(id: 'l2', name: 'Akbor', phone: '01933445577', transportType: 'Laborer', avatarUrl: 'https://images.unsplash.com/photo-1501196354995-cbb51c65aaea?w=200'),
    DriverModel(id: 'l3', name: 'Rubel', phone: '01833445588', transportType: 'Laborer', avatarUrl: 'https://images.unsplash.com/photo-1544168190-79c1542700f5?w=200'),
    DriverModel(id: 'l4', name: 'Imran Helper', phone: '01633445599', transportType: 'Laborer', avatarUrl: 'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=200'),
    DriverModel(id: 'l5', name: 'Shafik', phone: '01533445500', transportType: 'Laborer', avatarUrl: 'https://images.unsplash.com/photo-1555952517-2e8af1a4f005?w=200'),
  ];
}

class DriverReview {
  final String reviewer;
  final String text;
  final double rating;

  const DriverReview({
    required this.reviewer,
    required this.text,
    required this.rating,
  });
}
