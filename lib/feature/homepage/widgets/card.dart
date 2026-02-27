import 'package:flutter/material.dart';

class CardUsuario extends StatelessWidget {
  final String name;
  final String data;
  const CardUsuario({super.key, required this.name, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.green),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(name),
                  Spacer(flex: 1),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.green
                    ),
                    child: Text("Teste", style: TextStyle(color: Colors.white),),
                  ),
                ],
              ),
              Text(data),
            ],
          ),
        ),
      ),
    );
  }
}
