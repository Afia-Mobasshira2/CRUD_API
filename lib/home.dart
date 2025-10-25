import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(/// pura school er decision -> material , classroom er decision -> scaffold
      appBar: AppBar(
        title: Text('This is app bar'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 243, 193, 85), //color likhte hoi colors. dia
      ),
      body: SingleChildScrollView(
        child: Row(
           children:[
            Text('Body',
            style:TextStyle(
        fontSize: 15,
           color: const Color.fromARGB(255, 189, 115, 5),
          
        
             ),),
            Text('Body',
           style:TextStyle(
        fontSize: 15,
           color: const Color.fromARGB(255, 189, 115, 5),
          
        
             ),),
            Text('Body',
            style:TextStyle(
        fontSize: 15,
           color: const Color.fromARGB(255, 189, 115, 5),
          
        
             ),
            ),
            Text('Body',
            style:TextStyle(
        fontSize: 15,
           color: const Color.fromARGB(255, 189, 115, 5),
           )
            ),
           ],
        ),
      ),
        // Column(   ///single whiget-> multiple child/widget hold kore
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   crossAxisAlignment: CrossAxisAlignment.end,
        //      children: [
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),

        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        // Text('This is Body',
        // style:TextStyle(
        //   fontSize: 34,
        //   color: const Color.fromARGB(255, 189, 115, 5),
        //   fontWeight: FontWeight.bold,
        
        //     ),
        // ),
        
        
             
        //   ],
        //  ),
      );
      
  }
}