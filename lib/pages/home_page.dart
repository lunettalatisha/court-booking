import 'package:court_booking/widgets/button.dart';
import 'package:court_booking/pages/package_duration.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Sports Court", 
        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(padding: EdgeInsets.symmetric(
        horizontal: 30, vertical: 20),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
              ),
              elevation: 2,
              child: Column(
                children: [
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16)
                        ),
                        color: Colors.grey
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Futsal Court A", 
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16
                          ),
                          ),
                          Spacer(),
                          Icon(Icons.star, color: Colors.orange,),
                          Text("4.8", style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500 ))
                        ],
                      ),
                      SizedBox(height: 5,),
                      Text("Indoor || Air Conditioned",
                      style: GoogleFonts.poppins(
                        color: Colors.grey
                      ),
                      ),
                      SizedBox(height: 5,),
                      Row(
                        children: [
                          Text("Rp. 150.000/per hour",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                          ),
                          Spacer(),
                          CustomButton(
                            textButton: "Select", 
                            onPressedButton: () {       
                              Navigator.push(
                                context, 
                                MaterialPageRoute(builder: (context) => PackagePage()),
                              );
                            }, 
                            heightButton: 40,
                            widthButton: 120)
                        ],
                      )
                    ],
                  ),
                  )
                ],
              ),
            );
          } ,
          separatorBuilder: (context, index) => SizedBox(height: 15),
          itemCount: 8,

      )),
    );
  }
}