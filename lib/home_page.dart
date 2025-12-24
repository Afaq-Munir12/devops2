import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'crud_page.dart';

class HomePage extends StatelessWidget {
  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          child: Text("Go to Tasks Page"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CrudPage()),
            );
          },
        ),
      ),
    );
  }
}
