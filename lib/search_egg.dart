import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/screen_widgets/Egg.dart';
import 'package:flutter_application_3/filters.dart';

class ScreenEgg extends StatelessWidget {
  const ScreenEgg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        cursorColor: Colors.blueGrey,
                        decoration: InputDecoration(
                          fillColor: Color(0xffF2F3F2),
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color(0xff181B19),
                          ),
                          hintText: "Egg",
                          hintStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                            color: Color(0xff181B19),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(
                              Icons.cancel,
                              color: Color.fromARGB(255, 153, 150, 150),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 19.9),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Filters()),
                        );
                      },
                      child: Icon(Icons.tune),
                    ),
                  ],
                ),
                SizedBox(height: 30),

                GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: .5,
                  ),
                  itemCount: 1,
                  itemBuilder: (context, index) => SearchEgg(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
