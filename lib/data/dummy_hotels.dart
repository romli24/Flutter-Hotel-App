import '../models/hotel.dart';
import '../models/room_option.dart';

final List<Hotel> dummyHotels = [
  Hotel(
    id: 'h1',
    name: 'Aby Hotel',
    location: 'Sukodono Lumajang',
    price: 316724,
    imageUrls: [
      'assets/img/abyhotel1.jpeg',
      'assets/img/abyhotel2.jpg',
      'assets/img/abyhotel3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 153934),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 250343),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 316724),
    ],
  ),

  Hotel(
    id: 'h2',
    name: 'Hotel Grand Aloha',
    location: 'Lumajang',
    price: 339476,
    imageUrls: [
      'assets/img/grandaloha1.jpg',
      'assets/img/grandaloha2.jpg',
      'assets/img/grandaloha3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 170243),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 265344),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 339476),
    ],
  ),

  Hotel(
    id: 'h3',
    name: 'Dira Hotel Kencong',
    location: 'Kencong Jember',
    price: 225453,
    imageUrls: [
      'assets/img/dira1.jpg',
      'assets/img/dira2.jpg',
      'assets/img/dira3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 138472),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 163572),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 225453),
    ],
  ),

  Hotel(
    id: 'h4',
    name: 'Gajah Mada Hotel, Resto & Hall Lumajang',
    location: 'Lumajang',
    price: 378992  ,
    imageUrls: [
      'assets/img/gajahmada1.jpg',
      'assets/img/gajahmada2.jpg',
      'assets/img/gajahmada3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 192386),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 299374),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 378992),
    ],
  ),

  Hotel(
    id: 'h5',
    name: 'Hotel Cantik Lumajang',
    location: 'Lumajang',
    price: 159386,
    imageUrls: [
      'assets/img/hotelcantik1.jpg',
      'assets/img/hotelcantik2.jpg',
      'assets/img/hotelcantik3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 103962),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 127634),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 159386),
    ],
  ),

  Hotel(
    id: 'h6',
    name: 'Hotel Lumajang',
    location: 'Lumajang',
    price: 150000,
    imageUrls: [
      'assets/img/hotellumajang1.jpg',
      'assets/img/hotellumajang2.jpg',
      'assets/img/hotellumajang3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 100000),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 125000),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 150000),
    ],
  ),

  Hotel(
    id: 'h7',
    name: 'Khayyira Hotel Syariah',
    location: 'Sukodono Lumajang',
    price: 216710,
    imageUrls: [
      'assets/img/khayyira1.jpg',
      'assets/img/khayyira2.jpg',
      'assets/img/khayyira3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 109823),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 147239),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 216710),
    ],
  ),

  Hotel(
    id: 'h8',
    name: 'Hotel Maharaja',
    location: 'Klakah Lumajang',
    price: 201391,
    imageUrls: [
      'assets/img/maharaja1.jpg',
      'assets/img/maharaja2.jpg',
      'assets/img/maharaja3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 117249),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 152039),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 201391),
    ],
  ),

  Hotel(
    id: 'h9',
    name: 'Prima Hotel',
    location: 'Sukodono Lumajang',
    price: 163334,
    imageUrls: [
      'assets/img/primahotel1.jpg',
      'assets/img/primahotel2.jpg',
      'assets/img/primahotel3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 110923),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 134723),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 163334),
    ],
  ),

  Hotel(
    id: 'h10',
    name: 'Hotel Somanake',
    location: 'Lumajang',
    price: 153923,
    imageUrls: [
      'assets/img/somanake1.jpg',
      'assets/img/somanake2.jpg',
      'assets/img/somanake3.jpg',
    ],
    rooms: [
      RoomOption(name: 'Standard Room', imageUrl: 'assets/img/standardroom.jpg', price: 107293),
      RoomOption(name: 'Superior Room', imageUrl: 'assets/img/superiorroom.jpg', price: 126537),
      RoomOption(name: 'Deluxe Room', imageUrl: 'assets/img/deluxeroom.jpg', price: 153923),
    ],
  ),
];
