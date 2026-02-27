import 'package:flutter/material.dart';
import 'package:oficina_flutter/feature/homepage/model/user.dart';
import 'package:oficina_flutter/feature/homepage/service/user_services.dart';
import 'package:oficina_flutter/feature/homepage/widgets/card.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int counter = 1;
  final List<User> usuarios = [];
  final UserServices userServices = UserServices();

  @override
  void initState() {
    super.initState();
    print("initState");
    setState(() {
      userServices.getUsers().then((data) => usuarios.addAll(data));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Teste", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: usuarios.length,
          itemBuilder: (context, index) => CardUsuario(
            name: usuarios[index].name,
            data: usuarios[index].birth,
          ),
        ),
      ),
    );
  }
}
