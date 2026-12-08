import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/Option.dart';
import 'package:flutter_application_3/login_screen.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ScrollNotificationObserver(
        child: Column(
          children: [
            SizedBox(height: 25.99),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(27),
                    child: Image.asset(
                      "assets/image_account.jpg",
                      width: 63.44,
                      height: 64.32,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 25.55),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                "Afsar Hossen",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xff181725),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 10.55),
                            Icon(Icons.edit, color: Color(0xff53B175)),
                          ],
                        ),
                        //  SizedBox(height: 5),
                        Text(
                          "Imshuvo97@gmail.com",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xff7C7C7C),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 41.66),
            Divider(),
            Option(icon: Icon(Icons.shopping_bag_outlined), text: "Orders"),
            Divider(),
            Option(icon: Icon(Icons.contact_mail_outlined), text: "My Details"),
            Divider(),
            Option(
              icon: Icon(Icons.location_on_outlined),
              text: "Delivery Address",
            ),
            Divider(),
            Option(icon: Icon(Icons.credit_card), text: "Payment Methods"),
            Divider(),
            Option(icon: Icon(Icons.local_offer_outlined), text: "Promo Cord"),
            Divider(),
            Option(
              icon: Icon(Icons.notifications_outlined),
              text: "Notifecations ",
            ),
            Divider(),
            Option(icon: Icon(Icons.help_outline_outlined), text: "Help"),
            Divider(),
            Option(icon: Icon(Icons.error_outline), text: 'About'),
            Divider(),
            SizedBox(height: 52.23),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.58),
              child: InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                    (e) => false,
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 24.5),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffF2F3F2),
                    borderRadius: BorderRadius.circular(19),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.17),
                    child: Row(
                      children: [
                        Icon(Icons.logout_outlined, color: Color(0xff53B175)),
                        SizedBox(width: 95),
                        Text(
                          "Log Out",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight(600),
                            color: Color(0xff53B175),
                          ),
                        ),
                      ],
                    ),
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
