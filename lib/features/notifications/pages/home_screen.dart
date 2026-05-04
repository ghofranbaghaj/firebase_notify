import 'package:flutter/material.dart';
import '../notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String token = "اضغط الزر لجلب التوكن";

  getToken() async {
    String? myToken = await NotificationService.getDeviceToken();

    setState(() {
      token = myToken ?? "No Token";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase Notify"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(token),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: getToken,
              child: const Text("Get Token"),
            ),
          ],
        ),
      ),
    );
  }
}