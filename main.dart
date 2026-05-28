import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MovieScreen(),
    );
  }
}

//////////////////////////////////////////////////////
// SCREEN 1
//////////////////////////////////////////////////////

class MovieScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f3ef),

      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            SizedBox(height: 60),

            Text(
              "PRAKTIKUM PAB",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            //////////////////////////////////////////////////////
            // GAMBAR
            //////////////////////////////////////////////////////

            Container(
              height: 300,
              width: 220,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),

                image: DecorationImage(
                  image: NetworkImage(
                    "https://picsum.photos/300/500",
                  ),
                  fit: BoxFit.cover,
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 5,
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            //////////////////////////////////////////////////////
            // BUTTON PLAY
            //////////////////////////////////////////////////////

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                minimumSize: Size(220, 55),
              ),

              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomeScreen(),
                  ),
                );
              },

              child: Text(
                "Play",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),

      //////////////////////////////////////////////////////
      // BOTTOM NAVIGATION
      //////////////////////////////////////////////////////

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xff1d2940),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,

        currentIndex: 1,

        onTap: (index) {

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomeScreen(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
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

//////////////////////////////////////////////////////
// SCREEN 2
//////////////////////////////////////////////////////

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f3ef),

      body: Column(
        children: [

          SizedBox(height: 60),

          Center(
            child: Text(
              "PRAKTIKUM PAB",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 30),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),

              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,

                children: List.generate(
                  6,
                      (index) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),

                      image: DecorationImage(
                        image: NetworkImage(
                          "https://picsum.photos/200?random=$index",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      //////////////////////////////////////////////////////
      // BOTTOM NAVIGATION
      //////////////////////////////////////////////////////

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xff1d2940),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,

        currentIndex: 0,

        onTap: (index) {

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MovieScreen(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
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