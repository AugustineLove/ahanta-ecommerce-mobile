import 'package:flutter/material.dart';
import 'package:new_ecommerce/widgets/purchased_card.dart';

class PurchaseHistory extends StatelessWidget {
  const PurchaseHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Purchase History',
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
          ),
        ),
        toolbarHeight: 180,
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            return const Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  PurchasedCard(
                    whatPurchased: 'Jollof rice with spaghetti',
                    totalAmount: 'GHc 50.00',
                    dateDelivered: '21/06/23',
                  ),
                ],
              ),
            );
          }),
    );
  }
}
