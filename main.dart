import 'package:flutter/material.dart';

void main() {
  runApp(SignInApp());
}

class SignInApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignInPage(),
    );
  }
}

class SignInPage extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(15),
            ),
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Sign In",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                // Username field
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                // Job field
                TextField(
                  controller: jobController,
                  decoration: InputDecoration(
                    labelText: "Job",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Navigate directly to ProfileScreen and pass username and job
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileScreen(
                          name: usernameController.text.isEmpty
                              ? "Guest"
                              : usernameController.text,
                          job: jobController.text.isEmpty
                              ? "Unknown"
                              : jobController.text,
                        ),
                      ),
                    );
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final String name;
  final String job;

  const ProfileScreen({super.key, required this.name, required this.job});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: MediaQuery.of(context).size.height * 0.15),

              // Profile Image
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'data:image/jpeg;base64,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',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 40),

              // Display username and job dynamically
              Text(
                'Hi, I am $name,\n$job',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF1E2849),
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),

              SizedBox(height: 30),

              Text(
                'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. '
                'Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6E7A90),
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              SizedBox(height: 40),

              SizedBox(
                width: screenWidth * 0.75,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Back to Sign In
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF75D65),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    "Back",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
