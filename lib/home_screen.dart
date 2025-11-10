import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/bloc/counter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    assert(1 == 1);
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Container(
            height: 100,
            color: Colors.red,
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: 200,
            color: Colors.red,
            height: 100,
          ),
          Container(
            width: 200,
          ),
          Container(
            width: 200,
          ),
          Container(
            width: 200,
            color: Colors.red,
          ),
          Container(
            width: 200,
            color: Colors.red,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              IconButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(Increment());
                  },
                  icon: const Icon(Icons.add)),
              BlocBuilder<CounterBloc, int>(
                builder: (context, state) {
                    return Text(context.read<CounterBloc>().state.toString());
                 
                },
              ),
              IconButton(
                  onPressed: () {
                    context.read<CounterBloc>().add(Decrement());
                  },
                  icon: const Icon(Icons.flutter_dash)),
            ],
          ),
          Container(
            width: 200,
            height: 100,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
