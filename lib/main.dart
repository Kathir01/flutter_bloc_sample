import 'package:bloc_test/bloc/counter_bloc.dart';
import 'package:bloc_test/bloc/users_bloc.dart';
import 'package:bloc_test/screens/users_screen.dart';
import 'package:bloc_test/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CounterBloc>(create: (context) => CounterBloc()),
        BlocProvider<UsersBloc>(
          create: (context) => UsersBloc(apiService: ApiService()),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter BLoC Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const MainNavigationScreen(),
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const MyHomePage(title: 'Counter Example'),
    const UsersScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void mathCal() {
    List<Map<String, dynamic>> nums = [
      {"name": "a", "age": 40},
      {"name": "b", "age": 50},
      {"name": "c", "age": 60},
      {"name": "d", "age": 70},
      {"name": "e", "age": 80},
      {"name": "f", "age": 90},
    ];

    int sum = nums.fold(0, (prev, el) => prev + (el["age"] as int));
    print("Total age: $sum");
  }

  @override
  Widget build(BuildContext context) {
    mathCal();
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Counter',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'API Users'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        onTap: _onItemTapped,
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterBloc, CounterState>(
      listener: (context, state) {
        if (state is CounterUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Counter updated to: ${state.counter}'),
              duration: const Duration(milliseconds: 300),
            ),
          );
        } else if (state is CounterError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Maximum limit reached! ${state.message}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(title),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('You have pushed the button this many times:'),
                Text(
                  '${state.counter}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: state is CounterError ? Colors.red : null,
                    fontWeight: state is CounterError ? FontWeight.bold : null,
                  ),
                ),
                if (state is CounterError)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Maximum limit reached!',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FloatingActionButton(
                      onPressed: () =>
                          context.read<CounterBloc>().add(DecrementCounter()),
                      tooltip: 'Decrement',
                      child: const Icon(Icons.remove),
                    ),
                    FloatingActionButton(
                      onPressed: state is CounterError
                          ? null // Disable button when in error state
                          : () => context.read<CounterBloc>().add(
                              IncrementCounter(),
                            ),
                      tooltip: 'Increment',
                      backgroundColor: state is CounterError
                          ? Colors.grey
                          : null,
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: state is CounterError
                ? null // Disable button when in error state
                : () => context.read<CounterBloc>().add(IncrementCounter()),
            tooltip: 'Increment',
            backgroundColor: state is CounterError ? Colors.grey : null,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
