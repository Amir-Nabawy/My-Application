import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/data_myCar.dart';

class Cartitem extends StatelessWidget {
  const Cartitem({super.key, required this.dataCar});
  final DataCar dataCar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(dataCar.image, height: 65),
          SizedBox(width: 35),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dataCar.nametext,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5),

                Text( dataCar.text, style: TextStyle(color: Color(0xff7C7C7C))),
                SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      child: Icon(
                        Icons.remove,
                        color: Color(0xffB3B3B3),
                        size: 17,
                      ),
                    ),
                    SizedBox(width: 17.45),
                    Text(
                      dataCar.count.toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(600),
                      ),
                    ),
                    SizedBox(width: 17.45),

                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      child: Icon(
                        Icons.add,
                        color: Color(0xff53B175),
                        size: 17,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.close),
              SizedBox(height: 55),
              Text(
                "\$${dataCar.price}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
