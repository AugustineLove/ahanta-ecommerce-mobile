import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_ecommerce/constants/appColors.dart';
import 'package:new_ecommerce/constants/appConstants.dart';
import 'package:new_ecommerce/models/driver.dart';
import 'package:new_ecommerce/models/vendor.dart';
import 'package:url_launcher/url_launcher.dart';

class TransportCard extends StatelessWidget {
  final DriverData driverData; 
  final VoidCallback onTap;
  String? description;

   TransportCard({
    super.key,
    required this.driverData,
    required this.onTap,
    this.description,
  });

  @override
  Widget build(BuildContext context) {

    final myAppColors = AppColors();
    final size = MediaQuery.of(context).size;
    final cardWidth = size.width * 0.45; // Responsive card width

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(size.width * 0.02), // Responsive margin
        padding: EdgeInsets.all(size.width * 0.03), // Responsive padding
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image and Avatar Section
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: cardWidth * 0.6, // Responsive height
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/${driverData.vehicleType.toLowerCase()}_${driverData.vehicleColor.toLowerCase()}.jpg', 
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.directions_car_rounded,
                        size: cardWidth * 0.3,
                        color: Colors.grey[400],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: -cardWidth * 0.08,
                  child: Container(
                    width: cardWidth * 0.3,
                    height: cardWidth * 0.3,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        driverData.fullName.isNotEmpty 
                            ? driverData.fullName.substring(0, 1).toUpperCase()
                            : '?',
                        style: GoogleFonts.figtree(
                          color: myAppColors.primaryColor,
                          fontSize: cardWidth * 0.12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: size.height * 0.015),

            // Driver Name
            Flexible(
              child: Text(
                driverData.fullName,
                style: GoogleFonts.figtree(
                  fontSize: size.width * 0.038,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[900],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            
            SizedBox(height: size.height * 0.003),

            // Vehicle Number
            Flexible(
              child: Text(
                "No: ${driverData.vehicleNumber}",
                style: GoogleFonts.figtree(
                  fontSize: size.width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            
            SizedBox(height: size.height * 0.003),

            // Description - Fixed null check
            if (description != null && description!.isNotEmpty)
              Flexible(
                child: Text(
                  description!,
                  style: GoogleFonts.figtree(
                    fontSize: size.width * 0.03,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2, // Allow 2 lines for long labels
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),

            SizedBox(height: size.height * 0.008),

            Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  getVehicleIcon(driverData.vehicleType),
                  size: size.width * 0.04,
                  color: getVehicleColor(driverData.vehicleColor),
                ),
                SizedBox(width: size.width * 0.01),

                Flexible(
                  child: Text(
                    driverData.vehicleType,
                    style: GoogleFonts.figtree(
                      fontSize: size.width * 0.032,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                SizedBox(width: size.width * 0.02),

                Icon(
                  Icons.star_rounded,
                  size: size.width * 0.04,
                  color: Colors.amber,
                ),

                SizedBox(width: size.width * 0.005),

                Text(
                  driverData.rating.toString(),
                  style: GoogleFonts.figtree(
                    fontSize: size.width * 0.032,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),


            SizedBox(height: size.height * 0.01),

            // Phone Button
            InkWell(
              onTap: () async {
                final Uri phoneUri = Uri(
                  scheme: 'tel',
                  path: driverData.phoneNumber,
                );

                if (await canLaunchUrl(phoneUri)) {
                  await launchUrl(phoneUri);
                } else {
                  throw 'Could not launch phone dialer';
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.008,
                  horizontal: size.width * 0.03,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: myAppColors.primaryColor.withOpacity(0.1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.call,
                      size: size.width * 0.04,
                      color: myAppColors.primaryColor,
                    ),
                    SizedBox(width: size.width * 0.01),
                    Flexible(
                      child: Text(
                        driverData.phoneNumber,
                        style: GoogleFonts.figtree(
                          fontSize: size.width * 0.03,
                          fontWeight: FontWeight.w600,
                          color: myAppColors.primaryColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}