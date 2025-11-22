import 'dart:math';

import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  num result = 0;
  num number1 = 0;
  num number2 = 0;
  String icon = " ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 80,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "$number1",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          "$icon ",
                          style: TextStyle(color: Colors.white, fontSize: 40),
                        ),
                        Container(
                          height: 80,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "$number2",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          "=",
                          style: TextStyle(color: Colors.white, fontSize: 40),
                        ),
                        Container(
                          height: 80,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "$result",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "the first number",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),

                  Text(
                    "the second number",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      number1++;
                    });
                  },
                  child: Icon(Icons.add, color: Colors.green),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      number1--;
                    });
                  },
                  child: Icon(Icons.remove, color: Colors.green),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      number2++;
                    });
                  },
                  child: Icon(Icons.add, color: Colors.green),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      number2--;
                    });
                  },
                  child: Icon(Icons.remove, color: Colors.green),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilledButton(
                  onPressed: () {
                    setState(() {
                      result = number1 + number2;
                      icon = "+";
                    });
                  },
                  child: Text("+Addition", style: TextStyle(fontSize: 20)),
                ),
                FilledButton(
                  onPressed: () {
                    setState(() {
                      result = number1 - number2;
                      icon = "-";
                    });
                  },
                  child: Text("- subtraction", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilledButton(
                  onPressed: () {
                    setState(() {
                      result = number1 * number2;
                      icon = "*";
                    });
                  },
                  child: Text(
                    " *multiplication",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    if (number2 != 0) ;
                    setState(() {
                      result = number1 / number2;
                      icon = "/";
                    });
                  },

                  child: Text("/division", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilledButton(
                  onPressed: () {
                    setState(() {
                      result = pow(number1, number2);
                      icon = "^";
                    });
                  },
                  child: Text(
                    " ^ exponentiation",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    setState(() {
                      result = number1 % number2;
                      icon = "%";
                    });
                  },
                  child: Text(" % modules", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 30),
            CircleAvatar(
              backgroundColor: Colors.green,
              radius: 100,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    number1 = 0;
                    number2 = 0;
                    result = 0;
                    icon = " ";
                  });
                },
                child: Text("Rest all", style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
