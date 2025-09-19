import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const MyHomePage(title: 'Johnna Maeghan Boligao'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      
      appBar: AppBar(
        title: Text(widget.title),                 
        backgroundColor: const Color.fromARGB(255, 151, 188, 209),          
        leading: IconButton(
          icon: const Icon(Icons.menu),            
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),        
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),     
            onPressed: () {},
          ),
        ],
      ),

      
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 80,
                    color: const Color.fromARGB(255, 153, 194, 190),
                    margin: const EdgeInsets.all(5),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 80,
                    color: const Color.fromARGB(255, 204, 185, 156),
                    margin: const EdgeInsets.all(5),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Container(
                color: const Color.fromARGB(255, 187, 162, 162),
                child: const Center(
                  child: Text(
                    "Custom Padding/Margin",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),

            
            Image.network(
              'https://picsum.photos/200',
              height: 120,
            ),
          ],
        ),
      ),

      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}