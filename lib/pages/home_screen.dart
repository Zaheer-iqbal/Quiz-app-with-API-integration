import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool music = true;
  bool geography = false;
  bool fooddrink = false;
  bool sciencenature = false;
  bool entertainment = false;

  String? question, answer;

  // ✅ option list declare
  List<String> option = [];

  Future<void> fetchQuiz(String category) async {
    final response = await http.get(
      Uri.parse("https://api.api-ninjas.com/v1/trivia?category=$category"),
      headers: {
        'content-type': 'application/json',
        'X-Api-Key': 'APIKEY',
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> jsondata = jsonDecode(response.body);
      if (jsondata.isNotEmpty) {
        Map<String, dynamic> quiz = jsondata[0];
        question = quiz['question'];
        answer = quiz['answer'];
        option.clear();
        option.add(answer ?? "");
      }
      setState(() {});
    }
  }

  Future<void> RestOption() async {
    final response = await http.get(
      Uri.parse("https://api.api-ninjas.com/v1/randomword"),
      headers: {
        'Content-Type': 'application/json',
        'X-Api-Key': 'APIKEY',
      },
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = jsonDecode(response.body);
      if (jsonData.isNotEmpty) {
        String word = jsonData["word"].toString();
        option.add(word);
        if (option.length < 4) {
          RestOption();
        }
      }
      print(option);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset(
              "assets/images/bg.jpeg",
              fit: BoxFit.cover,
            ),
          ),

          // Buttons row
          Container(
            margin: EdgeInsets.only(top: 50),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      // 🎵 Music button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            music = true;
                            geography = false;
                            fooddrink = false;
                            sciencenature = false;
                            entertainment = false;
                          });
                        },
                        child: Container(
                          height: 40,
                          width: 100,
                          margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: music ? Colors.orange : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "Music",
                              style: TextStyle(
                                color: music ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 🌍 Geography button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            music = false;
                            geography = true;
                            fooddrink = false;
                            sciencenature = false;
                            entertainment = false;
                          });
                        },
                        child: Container(
                          width: 120,
                          margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: geography ? Colors.orange : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "Geography",
                              style: TextStyle(
                                color: geography ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 🍔 Food & Drink button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            music = false;
                            geography = false;
                            fooddrink = true;
                            sciencenature = false;
                            entertainment = false;
                          });
                        },
                        child: Container(
                          width: 150,
                          margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: fooddrink ? Colors.orange : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "Food & Drink",
                              style: TextStyle(
                                color: fooddrink ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 🔬 Science & Nature button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            music = false;
                            geography = false;
                            fooddrink = false;
                            sciencenature = true;
                            entertainment = false;
                          });
                        },
                        child: Container(
                          width: 180,
                          margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: sciencenature ? Colors.orange : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "Science & Nature",
                              style: TextStyle(
                                color: sciencenature ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 🎬 Entertainment button
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            music = false;
                            geography = false;
                            fooddrink = false;
                            sciencenature = false;
                            entertainment = true;
                          });
                        },
                        child: Container(
                          width: 160,
                          margin: EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: entertainment ? Colors.orange : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "Entertainment",
                              style: TextStyle(
                                color: entertainment ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),

                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 330,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Container(
                        width: MediaQuery.of(context).size.width / 3,
                        child: Text(
                          "Who Was The Midnight Rider ?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black, // ✅ fix color
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Answer options
                      SizedBox(height: 20),
                      Container(
                        height: 35,
                        margin: EdgeInsets.only(left: 10, right: 10),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black87),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "Elon Musk",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black, // ✅ fix color
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      Container(
                        height: 35,
                        margin: EdgeInsets.only(left: 10, right: 10),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black87),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "Albert Einstein",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black, // ✅ fix color
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      Container(
                        height: 35,
                        margin: EdgeInsets.only(left: 10, right: 10),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black87),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "Neail Jackson",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black, // ✅ fix color
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      Container(
                        height: 35,
                        margin: EdgeInsets.only(left: 10, right: 10),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black87),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            "Paul Davidson",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black, // ✅ fix color
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
