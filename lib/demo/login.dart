import 'package:flutter/material.dart';

class loginPage extends StatefulWidget{
  const loginPage({super.key});

  @override
  State<StatefulWidget> createState() {
   return loginPageState();
  }
  
}

class loginPageState extends State<loginPage>{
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
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Icon(Icons.person,size: 50,color: Colors.black,),
            ),
            Container(
              width: size.width/1.2,
              height: size.height/5,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white)

              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Signin"),
                  ),
                  Container(
                    margin: const EdgeInsets.all(5),
                    padding: const EdgeInsets.all(15),
                    width: size.width/1.4,
                    decoration: const BoxDecoration(
                      color: Colors.white
                    ),
                    child: const Text("Phone"),
                  ),
                  Container(
                    margin: const EdgeInsets.all(5),
                    padding: const EdgeInsets.all(15),
                    width: size.width/1.4,
                    decoration: const BoxDecoration(
                        color: Colors.white
                    ),
                    child: const Text("Password"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        child: const Text("Login"),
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