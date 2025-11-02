import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WaterTracker extends StatefulWidget {
  const WaterTracker({super.key});

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker> {


   TextEditingController glassCountCtrl = TextEditingController();

   List<WaterConsume> glassConsumeList = [];

   void addGlassOfWater(){
     final count = int.tryParse(glassCountCtrl.text) ??0;
     if(count <=0){
       showDialog(
         context: context,
         builder: (context) {
           return AlertDialog(
             title: Text('Invalid Input'),
             content: Text('Please add a glass of water 🥛'),
             actions: [
               TextButton(
                 onPressed: () {
                   Navigator.pop(context);
                 },
                 child: Text('OK'),
               ),
             ],
           );
         },
       );
     }

     WaterConsume consumeData = WaterConsume(time: DateTime.now(),
         glassCount: count);

     glassConsumeList.add(consumeData);

     glassCountCtrl.clear();
     setState(() {

     });
   }


   int totalWaterConsume(){
     int totalCount = 0;
     for(WaterConsume waterConsume in glassConsumeList){
       totalCount += waterConsume.glassCount;
     }
     return totalCount;
   }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue[50],
        appBar: AppBar(
          backgroundColor: Colors.blue[100],
          title: Text('Track Water',style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),),
          elevation: 0,
          centerTitle: true,
          leading: Icon(Icons.water_drop_outlined,color: Colors.blue,),
          actions: [Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.timelapse,color: Colors.blue,),
          ),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 15,),
             Center(
               child: GestureDetector(
                 onTap: addGlassOfWater,
                 child: Container(
                   height: 100,
                   decoration: BoxDecoration(
                     color: Colors.blue[300],
                     borderRadius: BorderRadius.circular(15),
                   ),
                   padding: EdgeInsets.all(15),
                   child: Image.asset('asset/glass-of-water.png'),
                 ),
               ),
             ),
            const SizedBox(height: 5,),
            Text('Tap here to add..',style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.blue.shade800,
            ),),
            const SizedBox(height: 10,),
            SizedBox(
              width: 150,
              child: TextField(
                controller: glassCountCtrl,
                decoration: InputDecoration(
                  labelText: 'Glass of Water',
                  labelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  // border: OutlineInputBorder(
                  //   borderSide: BorderSide(color: Colors.blue),
                  // ),
                  // focusedBorder: OutlineInputBorder(
                  //   borderSide: BorderSide(color: Colors.blue),
                  // ),
                  // enabledBorder: OutlineInputBorder(
                  //   borderSide: BorderSide(color: Colors.blue),
                  // ),
                  filled: true,
                  fillColor: Colors.blue[100],
                )
              ),
            ),
            const SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('History',style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                    color: Colors.grey,
                  ),),
                  Text('Total- ${totalWaterConsume()}',style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Divider(
                height: 12,
                color: Colors.blue[400],
              ),
            ),
            Expanded(
                child:
                glassConsumeList.isNotEmpty ?
                ListView.builder(
                  itemCount: glassConsumeList.length,
              itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue[100],
                  child: Text("${index + 1}"),
                ),
                title: Text(DateFormat.yMEd().add_jms().format(glassConsumeList[index].time),style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),),
                trailing: Text(glassConsumeList[index].glassCount.toString(),style: TextStyle(
                  fontSize: 20,
                ),),
              );
            },) : Center(
              child: Text('Add a glass of water',style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.blue[200],
                  ),),
            ),
            ) 
          ],
        ),
      ),
    );
  }
}


class WaterConsume{
  final DateTime time;
  final int glassCount;

  WaterConsume({required this.time,required this.glassCount});
}