import 'package:flutter/material.dart';
class Counterapp extends StatefulWidget {
  const Counterapp({super.key});

  @override
  State<Counterapp> createState() => _CounterappState();
}

class _CounterappState extends State<Counterapp> {
  int counter =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App",style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w900,
        ),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Text(counter.toString(),style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 100,
              color: Colors.black,
            ),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 5,
                backgroundColor: Colors.red,
              shape:RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              )
            ), onPressed: (){
                      setState(() {
                        counter--;
                        print(counter);
                      });

                }, child: Text("-",style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),)),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 5,
                backgroundColor: Colors.green,
              shape:RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              )
            ), onPressed: (){
                      setState(() {
                        counter++;
                        print(counter);
                      });

                }, child: Text("+",style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),)),
              ],
            ),
            SizedBox(height: 20,),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    elevation: 5,
                    backgroundColor: Colors.grey,
                    shape:RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    )
                ), onPressed: (){
              setState(() {
                counter=0;
                print(counter);
              });


            }, child: Text("Reset",style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),)),

          ],
        ),
      ),
    );
  }
}
