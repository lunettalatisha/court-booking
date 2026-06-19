import 'package:court_booking/pages/home_page.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class BookingSuccessPage extends StatelessWidget {
  final String courtName;
  final int durationHours;
  final int totalAmount;
  final String paymentMethod;

  const BookingSuccessPage({
    super.key,
    required this.courtName,
    required this.durationHours,
    required this.totalAmount,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'id_ID');
    final String today = DateFormat('MMM d').format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),

              // Checkmark icon
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 3),
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 44,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Booking Successful title
              Center(
                child: Text(
                  "Booking Successful",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  "Your court has been reserved successfully.",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Booking Details header
              Text(
                "Booking Details",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 16),

              _DetailRow(label: "Court Name", value: courtName),
              const SizedBox(height: 14),
              _DetailRow(label: "Date", value: today),
              const SizedBox(height: 14),
              _DetailRow(
                label: "Duration",
                value: "$durationHours ${durationHours == 1 ? 'hour' : 'hours'}",
              ),
              const SizedBox(height: 14),
              _DetailRow(label: "Payment Method", value: paymentMethod),

              const SizedBox(height: 20),
              Divider(color: Colors.grey.shade300, thickness: 1),
              const SizedBox(height: 16),

              // Total Price
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total Price",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  Text(
                    "Rp ${formatter.format(totalAmount)}",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Download Receipt button
              CustomButton(
                textButton: "Download Receipt",
                onPressedButton: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Receipt downloaded!",
                        style: GoogleFonts.poppins(),
                      ),
                      backgroundColor: Colors.black,
                    ),
                  );
                },
              ),

              const SizedBox(height: 14),

              // Back to Home
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ),
                      (route) => false,
                    );
                  },
                  child: Text(
                    "Back to Home",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.grey.shade500,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
