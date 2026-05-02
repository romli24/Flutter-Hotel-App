import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../screens/hotel_detail_screen.dart';
import '../utils/format_currency.dart';


class HotelCard extends StatelessWidget {
  final Hotel hotel;

  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HotelDetailScreen(hotel: hotel)),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Image.asset(hotel.imageUrls[0], fit: BoxFit.cover),
            ListTile(
              title: Text(hotel.name),
              subtitle: Text('${hotel.location} - ${formatRupiah(hotel.price)}'),
            ),
          ],
        ),
      ),
    );
  }
}
