// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // //
// // // void main() {
// // //   runApp(MyApp());
// // // }
// // //
// // // /// ---------------- APP ----------------
// // // class MyApp extends StatelessWidget {
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return GetMaterialApp(
// // //       debugShowCheckedModeBanner: false,
// // //       initialRoute: '/login',
// // //       getPages: [
// // //         GetPage(
// // //           name: '/login',
// // //           page: () => LoginPage(),
// // //           binding: LoginBinding(),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }
// // //
// // // /// ---------------- BINDING ----------------
// // // class LoginBinding extends Bindings {
// // //   @override
// // //   void dependencies() {
// // //     Get.lazyPut<LoginController>(() => LoginController());
// // //   }
// // // }
// // //
// // // /// ---------------- CONTROLLER ----------------
// // // class LoginController extends GetxController {
// // //   final formKey = GlobalKey<FormState>();
// // //
// // //   final email = ''.obs;
// // //   final password = ''.obs;
// // //   final isLoading = false.obs;
// // //
// // //   String? emailValidator(String? value) {
// // //     if (value == null || value.isEmpty) {
// // //       return 'Email is required';
// // //     }
// // //     if (!GetUtils.isEmail(value)) {
// // //       return 'Invalid email address';
// // //     }
// // //     return null;
// // //   }
// // //
// // //   String? passwordValidator(String? value) {
// // //     if (value == null || value.isEmpty) {
// // //       return 'Password is required';
// // //     }
// // //     if (value.length < 6) {
// // //       return 'Password must be at least 6 characters';
// // //     }
// // //     return null;
// // //   }
// // //
// // //   void submit() async {
// // //     if (!formKey.currentState!.validate()) return;
// // //
// // //     formKey.currentState!.save();
// // //
// // //     isLoading.value = true;
// // //
// // //     await Future.delayed(Duration(seconds: 2));
// // //
// // //     isLoading.value = false;
// // //
// // //     Get.snackbar(
// // //       'Success',
// // //       'Logged in successfully 🎉',
// // //       snackPosition: SnackPosition.BOTTOM,
// // //     );
// // //   }
// // // }
// // //
// // // /// ---------------- VIEW ----------------
// // // class LoginPage extends GetView<LoginController> {
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(title: Text('Login')),
// // //       body: Padding(
// // //         padding: const EdgeInsets.all(16),
// // //         child: Form(
// // //           key: controller.formKey,
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               TextFormField(
// // //                 decoration: InputDecoration(
// // //                   labelText: 'Email',
// // //                   border: OutlineInputBorder(),
// // //                 ),
// // //                 validator: controller.emailValidator,
// // //                 onSaved: (value) => controller.email.value = value!,
// // //               ),
// // //
// // //               SizedBox(height: 16),
// // //
// // //               TextFormField(
// // //                 decoration: InputDecoration(
// // //                   labelText: 'Password',
// // //                   border: OutlineInputBorder(),
// // //                 ),
// // //                 obscureText: true,
// // //                 validator: controller.passwordValidator,
// // //                 onSaved: (value) => controller.password.value = value!,
// // //               ),
// // //
// // //               SizedBox(height: 24),
// // //
// // //               Obx(() => SizedBox(
// // //                 width: double.infinity,
// // //                 height: 48,
// // //                 child: ElevatedButton(
// // //                   onPressed: controller.isLoading.value
// // //                       ? null
// // //                       : controller.submit,
// // //                   child: controller.isLoading.value
// // //                       ? CircularProgressIndicator(
// // //                     color: Colors.white,
// // //                   )
// // //                       : Text('Login'),
// // //                 ),
// // //               )),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// //
// // void main() {
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return GetMaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: AddressScreen(),
// //     );
// //   }
// // }
// //
// // class AddressModel {
// //   String name;
// //   String address;
// //   String phone;
// //
// //   AddressModel({
// //     required this.name,
// //     required this.address,
// //     required this.phone,
// //   });
// // }
// //
// // class AddressController extends GetxController {
// //   // Default selected address
// //   RxInt selectedIndex = 0.obs;
// //
// //   // Address list
// //   var addressList = <AddressModel>[
// //     AddressModel(
// //       name: "Home",
// //       address:
// //       "Nathubhai Tower, Front of Honda Showroom, Udhana, Surat, Gujarat 394210",
// //       phone: "9988556644",
// //     ),
// //     AddressModel(
// //       name: "Office",
// //       address:
// //       "9th Floor Jivan Jyot Building, Ring Road, Surat, Gujarat 395002",
// //       phone: "9988556644",
// //     ),
// //     AddressModel(
// //       name: "Warehouse",
// //       address:
// //       "Vesu Main Road, Near VR Mall, Surat, Gujarat 395007",
// //       phone: "9988556644",
// //     ),
// //   ].obs;
// //
// //   void selectAddress(int index) {
// //     selectedIndex.value = index;
// //   }
// // }
// //
// // class AddressScreen extends StatelessWidget {
// //   AddressScreen({super.key});
// //
// //   final AddressController controller = Get.find();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Select Address"),
// //       ),
// //       body: Obx(
// //             () => RadioGroup<int>(
// //           groupValue: controller.selectedIndex.value,
// //           onChanged: (value) {
// //             controller.selectAddress(value!);
// //           },
// //           child: ListView.builder(
// //             itemCount: controller.addressList.length,
// //             itemBuilder: (context, index) {
// //               final address = controller.addressList[index];
// //
// //               return InkWell(
// //                 onTap: () {
// //                   controller.selectAddress(index);
// //                 },
// //                 child: Container(
// //                   margin: const EdgeInsets.all(12),
// //                   padding: const EdgeInsets.all(14),
// //                   decoration: BoxDecoration(
// //                     border: Border.all(
// //                       color: controller.selectedIndex.value == index
// //                           ? Colors.blue
// //                           : Colors.grey.shade300,
// //                       width: 1.5,
// //                     ),
// //                     borderRadius: BorderRadius.circular(10),
// //                   ),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //
// //                       Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: [
// //
// //                           Text(
// //                             address.name,
// //                             style: const TextStyle(
// //                               fontWeight: FontWeight.bold,
// //                               fontSize: 16,
// //                             ),
// //                           ),
// //
// //                           Radio<int>(
// //                             value: index,
// //                           ),
// //                         ],
// //                       ),
// //
// //                       const SizedBox(height: 5),
// //
// //                       Text(address.address),
// //
// //                       const SizedBox(height: 5),
// //
// //                       Text(address.phone),
// //
// //                       const SizedBox(height: 10),
// //
// //                       if (controller.selectedIndex.value == index)
// //                         SizedBox(
// //                           width: double.infinity,
// //                           child: ElevatedButton(
// //                             onPressed: () {},
// //                             child: const Text("Deliver to this Address"),
// //                           ),
// //                         ),
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:timeline_tile/timeline_tile.dart';
// //
// // void main() {
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return const MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: StepperScreen(),
// //     );
// //   }
// // }
// //
// // class StepperScreen extends StatefulWidget {
// //   const StepperScreen({super.key});
// //
// //   @override
// //   State<StepperScreen> createState() => _StepperScreenState();
// // }
// //
// // class _StepperScreenState extends State<StepperScreen> {
// //   int currentStep = 2;
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Timeline Stepper")),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 40),
// //
// //           /// Timeline Stepper
// //           SizedBox(
// //             height: 90,
// //             child: Row(
// //               children: [
// //                 /// STEP 1
// //                 Expanded(
// //                   child: TimelineTile(
// //                     axis: TimelineAxis.horizontal,
// //                     alignment: TimelineAlign.center,
// //                     isFirst: true,
// //                     afterLineStyle: LineStyle(
// //                       color: currentStep >= 2
// //                           ? const Color(0xff637BDD)
// //                           : Colors.grey.shade300,
// //                       thickness: 2,
// //                     ),
// //                     indicatorStyle: IndicatorStyle(
// //                       width: 30,
// //                       height: 30,
// //                       indicator: _circle(1, currentStep >= 1),
// //                     ),
// //                     endChild: _title("Review", currentStep >= 1),
// //                   ),
// //                 ),
// //
// //                 /// STEP 2
// //                 Expanded(
// //                   child: TimelineTile(
// //                     axis: TimelineAxis.horizontal,
// //                     alignment: TimelineAlign.center,
// //                     isLast: true,
// //                     beforeLineStyle: LineStyle(
// //                       color: currentStep >= 2
// //                           ? const Color(0xff637BDD)
// //                           : Colors.grey.shade300,
// //                       thickness: 2,
// //                     ),
// //                     indicatorStyle: IndicatorStyle(
// //                       width: 30,
// //                       height: 30,
// //                       indicator: _circle(2, currentStep >= 2),
// //                     ),
// //                     endChild: _title("Payment", currentStep >= 2),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //
// //           const SizedBox(height: 50),
// //
// //           /// Buttons to test step change
// //           ElevatedButton(
// //             onPressed: () {
// //               setState(() {
// //                 currentStep = 1;
// //               });
// //             },
// //             child: const Text("Go to Review"),
// //           ),
// //
// //           ElevatedButton(
// //             onPressed: () {
// //               setState(() {
// //                 currentStep = 2;
// //               });
// //             },
// //             child: const Text("Go to Payment"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   /// Circle UI
// //   Widget _circle(int number, bool active) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         shape: BoxShape.circle,
// //         border: Border.all(
// //           color: active ? const Color(0xff637BDD) : Colors.grey,
// //           width: 2,
// //         ),
// //         color: Colors.white,
// //       ),
// //       alignment: Alignment.center,
// //       child: Center(
// //         child: Text(
// //           "$number",
// //           style: TextStyle(
// //             fontWeight: FontWeight.bold,
// //             color: active ? const Color(0xff637BDD) : Colors.grey,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   /// Title under step
// //   Widget _title(String text, bool active) {
// //     return Padding(
// //       padding: const EdgeInsets.only(top: 8),
// //       child: Center(
// //         child: Text(
// //           text,
// //           style: TextStyle(
// //             fontWeight: FontWeight.w600,
// //             color: active ? Colors.black : Colors.grey,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(debugShowCheckedModeBanner: false, home: CartDemo());
//   }
// }
//
// /// CONTROLLER
// class CartController extends GetxController {
//   RxInt quantity = 1.obs;
//   RxString selectedSize = "XXL".obs;
//
//   List<String> sizes = ["S", "M", "L", "XL", "XXL"];
//
//   void increase() {
//     quantity.value++;
//   }
//
//   void decrease() {
//     if (quantity.value > 1) {
//       quantity.value--;
//     }
//   }
//
//   void changeSize(String value) {
//     selectedSize.value = value;
//   }
// }
//
// /// MAIN SCREEN
// class CartDemo extends StatelessWidget {
//   CartDemo({super.key});
//
//   final CartController controller = Get.put(CartController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Cart Item')),
//       body: Center(
//         child: Obx(
//           () => Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               /// PRICE
//               const Text(
//                 "₹500.00",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//
//               const SizedBox(width: 15),
//
//               /// QUANTITY STEPPER
//               Container(
//                 padding: EdgeInsets.zero,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     /// DECREASE
//                     IconButton(
//                       icon: const Icon(Icons.remove,color: Colors.black,),
//                       style: IconButton.styleFrom(
//                         padding: EdgeInsets.zero,
//                         overlayColor: Colors.transparent
//                       ),
//                       onPressed: controller.decrease,
//                     ),
//
//                     /// QUANTITY
//                     Text(
//                       controller.quantity.value.toString(),
//                       style: const TextStyle(fontSize: 16),
//                     ),
//
//                     /// INCREASE
//                     IconButton(
//                       icon: const Icon(Icons.add,color: Colors.black,),
//                       style: IconButton.styleFrom(
//                           overlayColor: Colors.transparent,
//                         backgroundColor: Colors.grey.shade500,
//                         shape: RoundedRectangleBorder()
//                       ),
//                       onPressed: controller.increase,
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(width: 15),
//
//               /// SIZE DROPDOWN
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: DropdownButton<String>(
//                   value: controller.selectedSize.value,
//                   underline: const SizedBox(),
//                   icon: const Icon(Icons.keyboard_arrow_down),
//                   items: controller.sizes.map((size) {
//                     return DropdownMenuItem(value: size, child: Text(size));
//                   }).toList(),
//                   onChanged: (value) {
//                     controller.changeSize(value!);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: OrderDetailsScreen()));

class OrderDetailsScreen extends StatelessWidget {
  // Brand Colors
  final Color bgGrey = const Color(0xFFF9F9F9);
  final Color primaryBlue = const Color(0xFF637BDD);
  final Color textBlack = const Color(0xFF222222);
  final Color textGrey = const Color(0xFF444444);

  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: Icon(Icons.arrow_back, color: textBlack),
        title: Text("Order Details", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: Icon(Icons.search, color: textBlack), onPressed: () {}),
          IconButton(icon: Icon(Icons.shopping_cart_outlined, color: textBlack), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderHeader(),
            const SizedBox(height: 16),
            _buildTrackingSection(),
            const SizedBox(height: 16),
            _buildProductCard(),
            const SizedBox(height: 16),
            _buildAddressSection(),
            const SizedBox(height: 16),
            _buildPriceSummary(),
            const SizedBox(height: 24),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  // 1. Order ID and Status Card
  Widget _buildOrderHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Order ID: ORDER03957955", style: TextStyle(color: textGrey, fontSize: 12)),
              const SizedBox(height: 4),
              Text("Apr 17, 2026", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFF751A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Pending", style: TextStyle(color: Color(0xFFFF751A), fontWeight: FontWeight.bold, fontSize: 12)),
          )
        ],
      ),
    );
  }

  // 2. Order Tracking (Vertical)
  Widget _buildTrackingSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _buildTrackRow("Order Placed", "05:16 PM, 17 Apr", true, true),
          _buildTrackRow("Shipped", "Expected soon", false, true),
          _buildTrackRow("Delivered", "Pending", false, false),
        ],
      ),
    );
  }

  Widget _buildTrackRow(String title, String subtitle, bool isCompleted, bool showLine) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                color: isCompleted ? primaryBlue : Colors.grey[300], size: 20),
            if (showLine) Container(width: 2, height: 30, color: Colors.grey[200]),
          ],
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: textBlack, fontWeight: FontWeight.w600)),
            Text(subtitle, style: TextStyle(color: textGrey, fontSize: 12)),
          ],
        )
      ],
    );
  }

  // 3. Product Card
  Widget _buildProductCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              "https://via.placeholder.com/80", // Replace with API image URL
              width: 70, height: 70, fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Product12", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold, fontSize: 15)),
                Text("SKU: sku-012", style: TextStyle(color: textGrey, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Qty: 2", style: TextStyle(color: textGrey, fontSize: 13)),
                    Text("₹960.00", style: TextStyle(color: primaryBlue, fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 4. Delivery Address Section
  Widget _buildAddressSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: primaryBlue, size: 20),
              const SizedBox(width: 8),
              Text("Delivery Address", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "9th Floor, Nathubhai Tower, Jivan Jyot, Front of Honda Showroom, Udhana, Surat, Gujarat, 394210",
            style: TextStyle(color: textGrey, height: 1.4, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // 5. Price Summary
  Widget _buildPriceSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _priceRow("Subtotal", "₹960.00"),
          const SizedBox(height: 8),
          _priceRow("Shipping", "Free", isFree: true),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Order Total", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold, fontSize: 16)),
              Text("₹960.00", style: TextStyle(color: textBlack, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isFree = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: textGrey, fontSize: 14)),
        Text(value, style: TextStyle(color: isFree ? Colors.green : textBlack, fontWeight: FontWeight.w500)),
      ],
    );
  }

  // 6. Bottom Action Buttons
  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.file_download_outlined, size: 20),
            label: const Text("Download Invoice"),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {},
          child: Text("Need Help with this Order?", style: TextStyle(color: primaryBlue, fontWeight: FontWeight.bold)),
        )
      ],
    );
  }
}