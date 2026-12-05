import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/screen_widgets/Beverages_mune.dart';

class Beverages extends StatelessWidget {
  const Beverages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  Text(
                    "Beverages",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight(600)),
                  ),
                  Icon(Icons.tune),
                ],
              ),
            ),
            SizedBox(height: 29.8),

            Expanded(
              child: SingleChildScrollView(
                child: SizedBox(
                  height: 900,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.10,
                    ),
                    itemCount: 1,
                    itemBuilder: (context, index) => BeveragesMune(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
