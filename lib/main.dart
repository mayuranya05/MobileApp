import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "CW2",
      home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  String num1 = "";
  String num2 = "";
  String showvalue = "0";
  String Operator = "";
  double result = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculater")),
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(showvalue, style: TextStyle(fontSize: 40)),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "7";
                      showvalue = num1;
                    } else {
                      num2 += "7";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("7", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "8";
                      showvalue = num1;
                    } else {
                      num2 += "8";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("8", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "9";
                      showvalue = num1;
                    } else {
                      num2 += "9";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("9", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    Operator = "+";
                  });
                },
                child: Text("+", style: TextStyle(fontSize: 30)),
              ),
            ]
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "4";
                      showvalue = num1;
                    } else {
                      num2 += "4";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("4", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "5";
                      showvalue = num1;
                    } else {
                      num2 += "5";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("5", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "6";
                      showvalue = num1;
                    } else {
                      num2 += "6";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("6", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    Operator = "+";
                  });
                },
                child: Text("-", style: TextStyle(fontSize: 30)),
              ),
            ]
          ),SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "1";
                      showvalue = num1;
                    } else {
                      num2 += "1";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("1", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "2";
                      showvalue = num1;
                    } else {
                      num2 += "2";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("2", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "3";
                      showvalue = num1;
                    } else {
                      num2 += "3";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("3", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    Operator = "+";
                  });
                },
                child: Text("*", style: TextStyle(fontSize: 30)),
              ),
            ]
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (Operator.isEmpty){
                      num1 += "0";
                      showvalue = num1;
                    } else {
                      num2 += "0";
                      showvalue = num2;
                    }
                  });
                },
                child: Text("0", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    num1 = "";
                    num2 = "";
                    showvalue = "0";
                    Operator = "";
                  });
                },
                child: Text("C", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    if (num1 == "" || num2 == "") return;
                    if (Operator == "+") {
                      result = double.parse(num1) + double.parse(num2);
                    } else if (Operator == "-") {
                      result = double.parse(num1) - double.parse(num2);
                    } else if (Operator == "*") {
                      result = double.parse(num1) * double.parse(num2);
                    } else if (Operator == "/") {
                      result = double.parse(num1) / double.parse(num2);
                    }

                    showvalue = result.toString();
                    num1 = result.toString();
                    num2 = "";
                    Operator = "";
                  });
                },
                child: Text("=", style: TextStyle(fontSize: 30)),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    Operator = "+";
                  });
                },
                child: Text("/", style: TextStyle(fontSize: 30)),
              ),
            ]
          )
        ]
      )),
    );
  }
}

