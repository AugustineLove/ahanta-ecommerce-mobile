import 'package:flutter/material.dart';

class PurchasedCard extends StatelessWidget {
  final String whatPurchased;
  final String totalAmount;
  final String dateDelivered;
  const PurchasedCard(
      {super.key,
      required this.whatPurchased,
      required this.totalAmount,
      required this.dateDelivered});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Container(
        height: 100,
        width: 320,
        decoration: BoxDecoration(
            border: Border.all(width: 0, color: Colors.white),
            color: Colors.white,
            borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(200),
                  child: Image.asset(
                    'assets/apliances.jpg',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(
                          whatPurchased,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ]),
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              totalAmount,
                              style: const TextStyle(color: Colors.red),
                            )
                          ]),
                      Row(children: [Text(dateDelivered)])
                    ]),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 12,
                        width: 12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.red,
                        ),
                        child: const Center(
                            child: Icon(
                          Icons.check,
                          size: 8,
                          color: Colors.white,
                        )),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text(
                        'Delivered',
                        style: TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
