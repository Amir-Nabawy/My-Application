import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/data_myCar.dart';

class Cartitem extends StatefulWidget {
  const Cartitem({super.key, required this.dataCar});
  final DataCar dataCar;

  @override
  State<Cartitem> createState() => _CartitemState();
}

class _CartitemState extends State<Cartitem> {
  int count = 1;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(widget.dataCar.image, height: 65),
          SizedBox(width: 35),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.dataCar.nametext,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5),

                Text(
                  widget.dataCar.text,
                  style: TextStyle(color: Color(0xff7C7C7C)),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            if (count > 0) {
                              count--;
                            }
                          });
                        },
                        icon: Icon(
                          Icons.remove,
                          color: Color(0xffB3B3B3),
                          size: 17,
                        ),
                      ),
                    ),
                    SizedBox(width: 17.45),
                    Text(
                      count.toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(600),
                      ),
                    ),
                    SizedBox(width: 17.45),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                        },
                        icon: Icon(
                          Icons.add,
                          color: Color(0xff53B175),
                          size: 17,
                        ),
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
                "\$${widget.dataCar.price}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
