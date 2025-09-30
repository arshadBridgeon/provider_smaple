import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_smaple/controller/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController firstvalue = TextEditingController();
    TextEditingController secondvalue = TextEditingController();
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(controller: firstvalue,),
          TextField(controller: secondvalue,),
          ElevatedButton(onPressed: (){
            final field1 = int.parse(firstvalue.text);
            final field2 = int.parse(secondvalue.text);

            Provider.of<PrividerSample>(context,listen: false).increment(field1, field2);
          }, child: Text('+')),
          ElevatedButton(onPressed: (){
            final field1 = int.parse(firstvalue.text);
            final field2 = int.parse(secondvalue.text);

            Provider.of<PrividerSample>(context,listen: false).decrement(field1, field2);
          }, child: Text('-')),
          Consumer<PrividerSample>(builder: (context, value, child){
            return Text('${value.total}');
          },)
        ],
      ),
    );
  }
}