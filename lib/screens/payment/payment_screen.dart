import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  String? paiement;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paiement"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            RadioListTile(
              value: "Mobile Money",
              groupValue: paiement,
              title: const Text("Mobile Money"),
              onChanged: (value) {
                setState(() {
                  paiement = value.toString();
                });
              },
            ),

            RadioListTile(
              value: "Carte Bancaire",
              groupValue: paiement,
              title: const Text("Carte Bancaire"),
              onChanged: (value) {
                setState(() {
                  paiement = value.toString();
                });
              },
            ),

            RadioListTile(
              value: "Virement Bancaire",
              groupValue: paiement,
              title: const Text("Virement Bancaire"),
              onChanged: (value) {
                setState(() {
                  paiement = value.toString();
                });
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Paiement effectué avec $paiement",
                      ),
                    ),
                  );

                },
                child: const Text(
                  "Payer",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}