import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart'; // ⭐ RAZORPAY IMPORT

class CheckoutSummaryScreen extends StatefulWidget {
  final Map<String, dynamic> productData;
  final DateTime startDate;
  final DateTime endDate;
  final int totalDays;
  final double totalAmount;

  const CheckoutSummaryScreen({
    super.key,
    required this.productData,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.totalAmount,
  });

  @override
  State<CheckoutSummaryScreen> createState() => _CheckoutSummaryScreenState();
}

class _CheckoutSummaryScreenState extends State<CheckoutSummaryScreen> {
  bool _agreedToDamagePolicy = false;
  bool _agreedToAllPolicies = false;
  final double cautionDeposit = 3000.0;

  final supabase = Supabase.instance.client;

  File? _selectedImage;
  String? _uploadedImageUrl;
  bool _isUploading = false;

  // ⭐ RAZORPAY INSTANCE
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    // Razorpay setup in InitState
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    super.dispose();
    // Memory leak aagama irukka Razorpay close panrom
    _razorpay.clear();
  }

  // ---------------- 💳 RAZORPAY EVENT HANDLERS ----------------
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Payment Success aana idhu run aagum
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Payment Successful! Order ID: ${response.paymentId}"),
        backgroundColor: Colors.green,
      ),
    );
    // Inga neenga Success Page-ku Navigate pannalam!
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Payment Fail aana idhu run aagum
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Payment Failed: ${response.message}"),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("External Wallet Selected: ${response.walletName}"),
      ),
    );
  }

  // ---------------- 💳 OPEN RAZORPAY CHECKOUT ----------------
  void openCheckout(double amountToPay) {
    var options = {
      // ⚠️ Use your Test Key from Razorpay Dashboard
      'key':
          'rzp_test_YOUR_KEY_HERE', // <--- IDHAI UNGA KEY VECHU REPLACE PANNUNGA
      'amount': (amountToPay * 100)
          .toInt(), // Razorpay expects amount in PAISE (so multiply by 100)
      'name': 'ProCamHire',
      'description': 'Rental Payment for ${widget.productData['name']}',
      'prefill': {
        'contact': '9876543210', // User oda phone number eduthu inga podalam
        'email': 'santhosh@example.com', // User email eduthu inga podalam
      },
      'external': {
        'wallets': ['paytm'],
      },
      'theme': {
        'color': '#113C4A', // Unga app oda theme color
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedFile != null) {
      setState(() => _selectedImage = File(pickedFile.path));
      _uploadToSupabase();
    }
  }

  Future<void> _uploadToSupabase() async {
    if (_selectedImage == null) return;
    setState(() => _isUploading = true);

    try {
      final fileName = 'id_${DateTime.now().millisecondsSinceEpoch}.jpg';
      await supabase.storage
          .from('id_proofs')
          .upload(
            fileName,
            _selectedImage!,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );
      final publicUrl = supabase.storage
          .from('id_proofs')
          .getPublicUrl(fileName);

      setState(() {
        _uploadedImageUrl = publicUrl;
        _isUploading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("ID Proof Uploaded Successfully ✅"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      setState(() => _isUploading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Upload Failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double grandTotal = widget.totalAmount + cautionDeposit;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Checkout Summary",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // USER DETAILS
            const Text(
              "Your Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildTextField(
                    label: "Full Name",
                    icon: Icons.person,
                    hint: "Enter your name",
                  ),
                  const SizedBox(height: 15),
                  _buildTextField(
                    label: "Phone Number",
                    icon: Icons.phone,
                    hint: "Enter your mobile number",
                    isNumber: true,
                  ),
                  const SizedBox(height: 15),
                  _buildTextField(
                    label: "Delivery Address",
                    icon: Icons.location_on,
                    hint: "Enter full address",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ID PROOF UPLOAD
            const Text(
              "ID Proof (Aadhar / PAN)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    style: BorderStyle.solid,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: _isUploading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.black),
                      )
                    : _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.file(_selectedImage!, fit: BoxFit.cover),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: CircleAvatar(
                                backgroundColor: Colors.white.withValues(
                                  alpha: 0.8,
                                ),
                                child: const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.upload_file,
                            size: 40,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Tap to upload front side of ID",
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),

            // BOOKING SUMMARY
            const Text(
              "Booking Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _summaryRow(
                    "Equipment",
                    widget.productData['name'] ?? "Camera Gear",
                    isBold: true,
                  ),
                  const Divider(height: 30),
                  _summaryRow("From", _formatDate(widget.startDate)),
                  const SizedBox(height: 10),
                  _summaryRow("To", _formatDate(widget.endDate)),
                  const SizedBox(height: 10),
                  _summaryRow("Total Days", "${widget.totalDays} Days"),
                  const Divider(height: 30),
                  _summaryRow(
                    "Rent per day",
                    "₹ ${widget.productData['price']}",
                  ),
                  const SizedBox(height: 10),
                  _summaryRow(
                    "Total Rent",
                    "₹ ${widget.totalAmount.toStringAsFixed(0)}",
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Caution Deposit",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                            ),
                          ),
                          const Text(
                            "(Refundable)",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "₹ ${cautionDeposit.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  _summaryRow(
                    "Grand Total",
                    "₹ ${grandTotal.toStringAsFixed(0)}",
                    isTotal: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // RENTAL POLICIES
            const Text(
              "Rental Policies",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: Colors.black,
              title: const Text(
                "I agree to pay for any physical damage caused to the equipment.",
                style: TextStyle(fontSize: 14),
              ),
              value: _agreedToDamagePolicy,
              onChanged: (val) =>
                  setState(() => _agreedToDamagePolicy = val ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: Colors.black,
              title: const Text(
                "I agree to all the rental policies and terms & conditions.",
                style: TextStyle(fontSize: 14),
              ),
              value: _agreedToAllPolicies,
              onChanged: (val) =>
                  setState(() => _agreedToAllPolicies = val ?? false),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),

      // ---------------- ⭐ PROCEED TO PAYMENT BUTTON ⭐ ----------------
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (_uploadedImageUrl == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please upload an ID Proof!"),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }
              if (!_agreedToDamagePolicy || !_agreedToAllPolicies) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please accept both rental policies."),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // ⭐ RAZORPAY OPEN AAGUM ⭐
              openCheckout(grandTotal);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  (_agreedToDamagePolicy &&
                      _agreedToAllPolicies &&
                      _uploadedImageUrl != null)
                  ? const Color(0xFF113C4A)
                  : Colors.grey.shade400,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Proceed to Payment",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required String hint,
    bool isNumber = false,
  }) {
    return TextField(
      keyboardType: isNumber ? TextInputType.phone : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value, {
    bool isBold = false,
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            color: isTotal ? Colors.black : Colors.grey[700],
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            color: isTotal ? Colors.red : Colors.black,
            fontWeight: (isBold || isTotal)
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
