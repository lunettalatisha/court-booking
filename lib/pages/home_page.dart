import 'package:court_booking/widgets/button.dart';
import 'package:court_booking/pages/package_duration.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourtModel {
  final String name;
  final String type;
  final String priceLabel;
  final int pricePerHour;
  final String rating;

  const CourtModel({
    required this.name,
    required this.type,
    required this.priceLabel,
    required this.pricePerHour,
    required this.rating,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<CourtModel> _courts = [
    CourtModel(
      name: 'Futsal Court A',
      type: 'Indoor || Air Conditioned',
      priceLabel: 'Rp. 150.000/per hour',
      pricePerHour: 150000,
      rating: '4.8',
    ),
    CourtModel(
      name: 'Basketball Court A',
      type: 'Indoor || Air Conditioned',
      priceLabel: 'Rp. 100.000/per hour',
      pricePerHour: 100000,
      rating: '4.7',
    ),
    CourtModel(
      name: 'Badminton Court A',
      type: 'Indoor || Air Conditioned',
      priceLabel: 'Rp. 75.000/per hour',
      pricePerHour: 75000,
      rating: '4.9',
    ),
    CourtModel(
      name: 'Tennis Court A',
      type: 'Outdoor',
      priceLabel: 'Rp. 120.000/per hour',
      pricePerHour: 120000,
      rating: '4.6',
    ),
    CourtModel(
      name: 'Volleyball Court A',
      type: 'Indoor || Air Conditioned',
      priceLabel: 'Rp. 80.000/per hour',
      pricePerHour: 80000,
      rating: '4.5',
    ),
    CourtModel(
      name: 'Futsal Court B',
      type: 'Outdoor',
      priceLabel: 'Rp. 100.000/per hour',
      pricePerHour: 100000,
      rating: '4.4',
    ),
    CourtModel(
      name: 'Basketball Court B',
      type: 'Outdoor',
      priceLabel: 'Rp. 75.000/per hour',
      pricePerHour: 75000,
      rating: '4.3',
    ),
    CourtModel(
      name: 'Badminton Court B',
      type: 'Indoor',
      priceLabel: 'Rp. 60.000/per hour',
      pricePerHour: 60000,
      rating: '4.7',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Sports Court",
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: ListView.separated(
          itemCount: _courts.length,
          separatorBuilder: (context, index) => const SizedBox(height: 15),
          itemBuilder: (context, index) {
            final CourtModel court = _courts[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: Column(
                children: [
                  Container(
                    height: 160,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      color: Colors.grey,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              court.name,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.star, color: Colors.orange),
                            Text(
                              court.rating,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          court.type,
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              court.priceLabel,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            CustomButton(
                              textButton: "Select",
                              onPressedButton: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PackagePage(
                                      courtName: court.name,
                                      courtType: court.type,
                                      pricePerHour: court.pricePerHour,
                                    ),
                                  ),
                                );
                              },
                              heightButton: 40,
                              widthButton: 120,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
