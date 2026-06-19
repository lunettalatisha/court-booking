import 'package:court_booking/pages/order_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class PackageModel {
  final int durationHours;
  final String label;
  final String description;
  final int price;

  const PackageModel({
    required this.durationHours,
    required this.label,
    required this.description,
    required this.price,
  });
}

class PackagePage extends StatelessWidget {
  final String courtName;
  final String courtType;
  final int pricePerHour;

  const PackagePage({
    super.key,
    required this.courtName,
    required this.courtType,
    required this.pricePerHour,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'id_ID');

    final List<PackageModel> packages = [
      PackageModel(
        durationHours: 1,
        label: '1 Hour',
        description: 'Perfect for training',
        price: pricePerHour,
      ),
      PackageModel(
        durationHours: 2,
        label: '2 Hours',
        description: 'Great for a full match',
        price: pricePerHour * 2,
      ),
      PackageModel(
        durationHours: 3,
        label: '3 Hours',
        description: 'Best value for tournaments',
        price: pricePerHour * 3,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Package Duration",
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: ListView.separated(
          itemCount: packages.length,
          separatorBuilder: (context, index) => const SizedBox(height: 15),
          itemBuilder: (context, index) {
            final PackageModel pkg = packages[index];
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderSummary(
                      courtName: courtName,
                      courtType: courtType,
                      durationHours: pkg.durationHours,
                      pricePerHour: pricePerHour,
                    ),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey, width: 1.3),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          pkg.label,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "Rp. ${formatter.format(pkg.price)}",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          pkg.description,
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "Per-session",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
