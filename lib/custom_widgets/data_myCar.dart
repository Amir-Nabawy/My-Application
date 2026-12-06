// ignore: file_names
class DataCar {
  String image;
  String nametext;
  String text;
  int count;
  String price;
  DataCar({
    required this.image,
    required this.nametext,
    required this.text,
    required this.count,
    required this.price,
  });
}

List<DataCar> dateCar = [

  DataCar(image: "assets/Bell.png", nametext: "Bell Pepper Red", text: "1kg, Price", count: 1, price: "4.99"),
  DataCar(image: "assets/egg.png", nametext: "Egg Chicken Red", text: "4pcs, Price", count: 1, price: "1.99"),
  DataCar(image: "assets/banana.png", nametext: "Organic Bananas", text: "12kg, Price", count: 1, price: "3.00"),
  DataCar(image: "assets/pngfuel_3.png", nametext: "Ginger", text: "250gm, Price", count: 1, price: "2.99"),

  
];
