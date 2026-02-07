import 'package:cubit_counter/counter_cubit.dart';
import 'package:cubit_counter/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CubitHomepage extends StatefulWidget {
  const CubitHomepage({super.key, required this.title});

  final String title;

  @override
  State<CubitHomepage> createState() => _CubitHomepageState();
}

class _CubitHomepageState extends State<CubitHomepage> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            BlocBuilder<CounterCubit, int>(
              builder: (BuildContext context, state) {
                return Text(
                  'Cubit Count: $state',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
                onPressed: (){
                  Navigator.push((context), MaterialPageRoute(builder: (context) => const MyHomePage(title: 'Cubit Page',),
                  ),
                  );
                },
                child: const Text("Counter Page")
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: context.read<CounterCubit>().increment,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          SizedBox(height: 8.0),
          FloatingActionButton(
            onPressed: context.read<CounterCubit>().decrement,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
