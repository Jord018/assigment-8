import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/counter_model.dart';

class CounterAction extends StatelessWidget {
  const CounterAction({super.key});

  void increament(BuildContext context) {
    final counter = Provider.of<CounterModel>(context, listen: false);
    counter.increament();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children:
      [FloatingActionButton(onPressed: () =>increament(context), tooltip: "Increment",
      child: const Icon(Icons.add),),
      FloatingActionButton(onPressed:() {Provider.of<CounterModel>(context, listen: false).reset();}, tooltip: "Reset",
      child: const Icon(Icons.refresh),),
      ],
    );
  }
}
