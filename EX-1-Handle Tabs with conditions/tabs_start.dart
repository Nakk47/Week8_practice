// import 'package:first_project/W8-PRACTICE/EX-1-Handle%20Tabs%20with%20conditions/tabs_final.dart';
import 'package:flutter/material.dart';

class GreenScreen extends StatelessWidget {
  const GreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: Center(child: Text("Green Screen")),
    );
  }
}

enum AppTabs { red, green, blue }

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AppTabs selectedTab = AppTabs.green;
  Widget get content {
    switch (selectedTab) {
      case AppTabs.green:
        return Container(
          color: Colors.green,
          child: Center(child: Text("GreenScreen")),
        
        );
      case AppTabs.red :
      return Container(
          color: Colors.red,
          child: Center(child: Text("GreenScreen")),
        );

      case AppTabs.blue:
        return Container(
          color: Colors.blue,
          child: Center(child: Text("BlueScreen")),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tabs navigation")),
      body: content,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.green,),
              onPressed: () {
                setState(() {
                  selectedTab = AppTabs.green;
                });
              },
            ),
             IconButton(
              icon: const Icon(Icons.home,color: Colors.red,),
              onPressed: () {
                setState(() {
                  selectedTab = AppTabs.red;
                });
              },
            ),
             IconButton(
              icon: const Icon(Icons.home , color: Colors.blue),
              onPressed: () {
                setState(() {
                  selectedTab = AppTabs.blue;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: App()));
}
