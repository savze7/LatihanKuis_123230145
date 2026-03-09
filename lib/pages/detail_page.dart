import 'package:flutter/material.dart';
import '../models/animal_model.dart';

class DetailPage extends StatelessWidget {
  final Animal animal;

  DetailPage({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              animal.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.contain, 
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Animal Details:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text('Height: ${animal.height}', style: TextStyle(fontSize: 16)),
                  Text('Weight: ${animal.weight}', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 20),
                  Text(
                    'Animal Activities:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  ...animal.activities.map((activity) => Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: Text('- $activity', style: TextStyle(fontSize: 16)),
                      )).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}