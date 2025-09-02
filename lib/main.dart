import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Car {
  String name;
  double price;
  int id;
  String brand;

  Car({required this.name, required this.price, required this.id, required this.brand});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Car> carList = [
    Car(name: "Tesla Model S", price: 79999.0, id: 201, brand: "Tesla"),
    Car(name: "BMW X5", price: 60999.0, id: 202, brand: "BMW"),
    Car(name: "Audi A6", price: 55999.0, id: 203, brand: "Audi"),
    Car(name: "Mercedes C-Class", price: 50999.0, id: 204, brand: "Mercedes"),
    Car(name: "Toyota Fortuner", price: 38999.0, id: 205, brand: "Toyota"),
    Car(name: "Hyundai Creta", price: 19999.0, id: 206, brand: "Hyundai"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Car Showroom",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Car Showroom"),
          backgroundColor: Colors.blueGrey,
        ),
        body: ListView.builder(
          itemCount: carList.length,
          itemBuilder: (context, index) {
            final car = carList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(car.name[0]),
                  ),
                  title: Text(car.name),
                  subtitle: Text("Price: ₹${car.price}, Brand: ${car.brand}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Book Car"),
                          content: Text("Would you like to book ${car.name}?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Ok"),
                            )
                          ],
                        ),
                      );
                    },
                    child: Text("Book"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${car.name} is selected."),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
