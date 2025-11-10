import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/bloc/counter_bloc.dart';
import 'package:p1/home_screen.dart';

void main() {
  runApp
  (
    // MultiBlocProvider(
    // providers: [
    //   BlocProvider(create: (context) => CounterBloc(),)
    // ],
    // child: const MyApp())
    const MyApp()
    );
}

class MyApp1 extends StatefulWidget {
  const MyApp1({super.key});

  @override
  State<MyApp1> createState() => _MyApp1State();
}

class _MyApp1State extends State<MyApp1> {
  @override
  void initState() {
    sC.add(4);
    super.initState();
  }


  StreamController sC = StreamController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){
                int no = Random().nextInt(10);
                print(no);
                sC.add(no);
              },
              child: const Icon(Icons.add),
            ),
            // StreamBuilder(stream: sC.stream, builder: (context,result)=> Text(result.data.toString())),
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>  MyApp2(sC2: sC,)));
              },
              child: const Text("Go to 2nd Page"),
            )
        
          ],
        ),
      ),
    );
  }
}

class MyApp2 extends StatefulWidget {
   const MyApp2({super.key, required this.sC2});

  final StreamController sC2;

  @override
  State<MyApp2> createState() => _MyApp2State();
}

class _MyApp2State extends State<MyApp2> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){
                widget.sC2.add("uehud");
              },
              child: const Icon(Icons.add),
            ),
            StreamBuilder(stream: widget.sC2.stream, builder: (context,result)=> Text(result.data.toString())),
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=> const MyApp1()));
              },
              child: const Text("Go to 2nd Page"),
            )
        
          ],
        ),
      ),
    );
  }
}

class MyApp3 extends StatefulWidget {
  const MyApp3({super.key});

  @override
  State<MyApp3> createState() => _MyApp3State();
}

class _MyApp3State extends State<MyApp3> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyApp1(),
    );
  }
}

