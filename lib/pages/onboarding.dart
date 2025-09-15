import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child:Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset("assets/images/bg.jpeg" ,fit: BoxFit.cover,)

            ),
            Center(child: Image.asset("assets/images/quiz.png")) ,
            SizedBox(height: 20,),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 70),
                    height: 45,
                    width: MediaQuery.of(context).size.width/2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,),
                    child: Center(child: Text("Start Play" , style:  TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),))

                  ),
                ),
              ],
            )
          ],
        ) ,
      ),
    );
  }
}
