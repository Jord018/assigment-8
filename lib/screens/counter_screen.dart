import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/counter_model.dart';
import '../widgets/counter_action.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Provider')),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      body: Consumer<CounterModel>(builder:(context, counter, child){
        return Center(child: Text("Count: ${counter.count}",
        style: const TextStyle(fontSize: 30),));
      }),
      floatingActionButton: const CounterAction(),
    );
  }
}
