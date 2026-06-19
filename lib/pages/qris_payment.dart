import 'package:court_booking/pages/booking_success.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class QrisPaymentPage extends StatelessWidget {
  final String courtName;
  final String courtType;
  final int durationHours;
  final int totalAmount;

  const QrisPaymentPage({
    super.key,
    required this.courtName,
    required this.courtType,
    required this.durationHours,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'id_ID');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "QRIS Payment",
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Payment Amount
            Text(
              "Payment Amount",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Rp ${formatter.format(totalAmount)}",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 24),

            // QR Code box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Icon(
                  Icons.qr_code_2,
                  size: 220,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Scan to Pay title
            Text(
              "Scan to Pay",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),

            // Description
            Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.6,
              ),
            ),

            const Spacer(),

            // I Have Paid button
            CustomButton(
              textButton: "I Have Paid",
              onPressedButton: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookingSuccessPage(
                      courtName: courtName,
                      durationHours: durationHours,
                      totalAmount: totalAmount,
                      paymentMethod: "QRIS",
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // Share & Save
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 18, color: Colors.grey),
                  label: Text(
                    "Share",
                    style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                  ),
                ),
                const SizedBox(width: 16),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download, size: 18, color: Colors.grey),
                  label: Text(
                    "Save",
                    style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
