import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../models/room_option.dart';
import '../payment/payment_service.dart';
import '../utils/format_currency.dart';

class BookingScreen extends StatefulWidget {
  final Hotel hotel;
  final RoomOption room;
  final int nights;

  const BookingScreen({
    super.key,
    required this.hotel,
    required this.room,
    required this.nights,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  bool _paying = false, _paid = false;
  String? _selectedBank;
  String? _selectedEWallet;

  final List<String> bankOptions = ['BRI', 'BNI', 'BCA', 'Mandiri'];
  final List<String> ewalletOptions = ['GoPay', 'OVO', 'DANA', 'LinkAja'];

  String? get _selectedMethod => _selectedBank ?? _selectedEWallet;

  @override
  Widget build(BuildContext context) {
    final total = widget.room.price * widget.nights;

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('Pembayaran'),
        elevation: 0,
      ),
      body: _paying
          ? const Center(child: CircularProgressIndicator())
          : _paid
              ? _buildSuccess(context)
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          widget.room.imageUrl,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // DETAIL CARD
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Detail Pesanan',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _item('Hotel', widget.hotel.name),
                              _item('Kamar', widget.room.name),
                              _item('Durasi', '${widget.nights} malam'),
                              _item('Harga / malam',
                                  formatRupiah(widget.room.price)),
                              const Divider(),
                              _item(
                                'Total',
                                formatRupiah(total),
                                isBold: true,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // PAYMENT CARD
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Metode Pembayaran',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text('Transfer Bank'),
                              const SizedBox(height: 5),
                              _dropdown(
                                hint: 'Pilih Bank',
                                value: _selectedBank,
                                items: bankOptions,
                                onChanged: (val) {
                                  setState(() {
                                    _selectedBank = val;
                                    _selectedEWallet = null;
                                  });
                                },
                              ),

                              const SizedBox(height: 15),

                              const Text('E-Wallet'),
                              const SizedBox(height: 5),
                              _dropdown(
                                hint: 'Pilih E-Wallet',
                                value: _selectedEWallet,
                                items: ewalletOptions,
                                onChanged: (val) {
                                  setState(() {
                                    _selectedEWallet = val;
                                    _selectedBank = null;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _selectedMethod == null
                              ? null
                              : () async {
                                  setState(() => _paying = true);
                                  bool success =
                                      await PaymentService.processPayment(total);
                                  setState(() {
                                    _paying = false;
                                    _paid = success;
                                  });
                                },
                          child: Text(
                            'Bayar ${formatRupiah(total)}',
                            style: const TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  // SUCCESS UI
  Widget _buildSuccess(BuildContext context) {
    return Center(
      child: Card(
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle,
                  color: Colors.green, size: 80),
              const SizedBox(height: 10),
              Text(
                'Pembayaran Berhasil',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
              const SizedBox(height: 10),
              Text('${widget.room.name} berhasil dipesan'),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                  ),
                  onPressed: () {
                    Navigator.popUntil(context, (r) => r.isFirst);
                  },
                  child: const Text('Selesai'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // ITEM ROW
  Widget _item(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.blue : null,
            ),
          ),
        ],
      ),
    );
  }

  // DROPDOWN STYLE
  Widget _dropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        hint: Text(hint),
        items: items.map((e) {
          return DropdownMenuItem(value: e, child: Text(e));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}