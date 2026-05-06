import 'package:flutter/material.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF113C4A), // Premium Dark Teal
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Rental Policies & T&C",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "ProCamHire - Official Rental Policy",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF113C4A),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Last updated: March 2026",
              style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            ),
            const SizedBox(height: 25),

            // Policies mapped out beautifully
            _buildPolicySection(
              title: "1. KYC & Identity Verification",
              content:
                  "• Users must provide a valid Government ID (Aadhar/PAN/Passport) during checkout.\n• The person picking up the equipment must be the same person whose ID is submitted.\n• ProCamHire reserves the right to reject a booking if the ID verification fails.",
            ),

            _buildPolicySection(
              title: "2. Caution Deposit & Payments",
              content:
                  "• A fully refundable caution deposit is mandatory for all rentals.\n• The deposit will be refunded within 24-48 hours after the equipment is returned and inspected for damages.\n• Full rental payment must be completed before or at the time of pickup.",
            ),

            _buildPolicySection(
              title: "3. Rental Period & Late Fees",
              content:
                  "• 1 Day rental is strictly calculated as 24 hours.\n• Late returns will attract a penalty fee of 1.5x the daily rental price per day of delay.\n• If you wish to extend the rental, you must inform us at least 12 hours before the return time.",
            ),

            _buildPolicySection(
              title: "4. Damage, Loss & Theft Liability",
              content:
                  "• The renter is 100% responsible for the equipment during the rental period.\n• Any physical damage, scratches on the sensor/lens, or water damage will be assessed, and repair costs will be deducted from the deposit. If costs exceed the deposit, the renter must pay the balance.\n• In case of theft or loss, the renter is liable to pay the full current market replacement value of the equipment and an FIR must be filed.",
            ),

            _buildPolicySection(
              title: "5. Equipment Handling",
              content:
                  "• Equipment should not be used in hazardous environments (e.g., heavy rain, sandstorms) without proper professional protection.\n• Do not attempt to repair or open any equipment. Only ProCamHire authorized technicians are allowed to service the gears.",
            ),

            _buildPolicySection(
              title: "6. Cancellation & Refunds",
              content:
                  "• Cancellations made 24 hours prior to the pickup time are eligible for a 100% refund.\n• Cancellations made within 24 hours of the pickup time will incur a 50% cancellation fee on the rental amount.",
            ),

            const SizedBox(height: 30),
            Center(
              child: Text(
                "By renting from ProCamHire, you agree to all the terms stated above.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPolicySection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.6, // Gives good line spacing for readability
            ),
          ),
        ],
      ),
    );
  }
}
