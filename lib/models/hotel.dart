import 'package:hotelmu/models/room_option.dart';

class Hotel {
  final String id;
  final String name;
  final String location;
  final double price;
  final List<String> imageUrls;
  final List<RoomOption> rooms;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrls,
    required this.rooms,
  });
}
