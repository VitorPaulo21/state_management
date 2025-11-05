import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:state_management/presentation/screens/bloc_screen.dart';
import 'package:state_management/presentation/screens/getx_screen.dart';
import 'package:state_management/presentation/screens/mobx_screen.dart';
import 'package:state_management/presentation/screens/riverpod_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("State Management App")),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(15),
          children: [
            Card(
              elevation: 3,
              child: ListTile(
                title: Text("Riverpod"),
                onTap: () {
                  Get.to(() => RiverpodScreen());
                },
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: Text("BLoC"),
                onTap: () {
                  Get.to(() => BlocScreen());
                },
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: Text("GetX"),
                onTap: () {
                  Get.to(() => GetxScreen());
                },
              ),
            ),
            Card(
              elevation: 3,
              child: ListTile(
                title: Text("MobX"),
                onTap: () {
                  Get.to(() => MobxScreen());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
