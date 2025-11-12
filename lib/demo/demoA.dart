import 'package:flutter/material.dart';

class DemoA extends StatefulWidget{
  const DemoA({super.key});

  @override
  State<StatefulWidget> createState() {
    return DemoAState();
  }
}
class DemoAState extends State<DemoA>{

  demofunc(size,String text){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: size.height/5,
          width: size.width/1.5,
          margin: const EdgeInsets.only(top: 15),
          decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.black)
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person,color: Colors.white,size: 25,),
              Text(text,style: const TextStyle(color: Colors.white
                  ,fontSize: 15,fontWeight: FontWeight.bold),)
            ],
          ),
        )
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
   return Scaffold(
     appBar: AppBar(),
     body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       crossAxisAlignment: CrossAxisAlignment.center,
       children: [
        demofunc(size, "demo text 1"),
         demofunc(size, "demo text 2"),
         demofunc(size, "demo text "),
       ],
     ),
   );
  }

}