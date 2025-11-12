import 'package:flutter/material.dart';

class loginpage extends StatefulWidget{
  const loginpage({super.key});

  @override
  State<StatefulWidget> createState() {
  return loginpageState();
  }
}
class loginpageState extends State<loginpage>{
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
   return Scaffold(
     body: SizedBox(
       width: size.width,
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           const Icon(Icons.person,size: 50,color: Colors.black,),
           Container(
             height: size.height/3,
             width: size.width/1.1,
             padding: const EdgeInsets.all(25),
             decoration: BoxDecoration(
               color: Colors.lightGreen,
               borderRadius: BorderRadius.circular(25),
             ),
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 const Text("Signin",style: TextStyle(color: Colors.white,fontSize: 20),),
                 Container(
                   width: size.width/1.2,
                   margin: const EdgeInsets.all(5),
                   padding: const EdgeInsets.all(15),
                   decoration: const BoxDecoration(
                     color: Colors.white
                   ),
                   child: const Text("Email/Phone Number"),
                 ),
                 Container(
                   width: size.width/1.2,
                   margin: const EdgeInsets.all(5),
                   padding: const EdgeInsets.all(15),
                   decoration: const BoxDecoration(
                       color: Colors.white
                   ),
                   child: const Text("Password"),
                 ),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Container(
                       margin: const EdgeInsets.all(5),
                       padding: const EdgeInsets.all(15),
                       decoration: const BoxDecoration(
                           color: Colors.brown
                       ),
                       child: const Text("Login",style: TextStyle(color: Colors.white),),
                     ),
                   ],
                 )
               ],
             ),
           )
         ],
       ),
     ),
   );
  }

}