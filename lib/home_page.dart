import 'package:drrible_design/util/emoticon_face.dart';
import 'package:drrible_design/util/exercise_tile.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon:Icon(Icons.home),label:'' ),
        BottomNavigationBarItem(icon:Icon(Icons.home),label:'' ),
        BottomNavigationBarItem(icon:Icon(Icons.home),label:'' ),
      ],),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [//greetings row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Hi Jared
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      
                      Text("Hi Sufiyan!",
                      style: TextStyle( fontSize: 20, 
                      color: Colors.white,
                      fontWeight: FontWeight.bold,),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Text( 
                        '23 Jan, 2021',
                        style: TextStyle(color: Colors.blue[200],),
                      )
                      
                    ],
                  ),
                      
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 31, 121, 210),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.all(16),
                    child: Icon(
                      Icons.notifications,
                      color: Colors.white,
                    ),
                  )
                      
                  //Notification
                ],
              ),
              SizedBox(
                height: 20,
              ),
                      
              //search bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue[600],
                  borderRadius: BorderRadius.circular(12),),
                padding: EdgeInsets.all(15),
                child: Row(
                  children: [
                    Icon(Icons.search,
                    color: const Color.fromARGB(255, 5, 9, 11),),
                    SizedBox(width: 10,),
                    Text("Search",
                    style: TextStyle( fontSize:20,color: Colors.white),),
              ],
              ),
              ),
              SizedBox(
                height: 25,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "How do you feel? ",
                    style: TextStyle(fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.more_horiz,
                  color: Colors.white,)
                ],
              ),
              SizedBox(
                height: 25,
              ),
                      
              //4 different faces
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                //bad
                Column(
                  children: [
                    EmoticonFace(
                      emoticon_face: '😔',
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text('Bad', style: TextStyle(color: Colors.white),)
                  ],
                ),
                      
                //fine 
                Column(
                  children: [
                    EmoticonFace(
                      emoticon_face: '😊',
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text('Fine', style: TextStyle(color: Colors.white),)
                  ],
                ),
                      
                //well
                Column(
                  children: [
                    EmoticonFace(
                      emoticon_face: '😁',
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text('Well', style: TextStyle(color: Colors.white),)
                  ],
                ),
                      
                //excellent 
                Column(
                  children: [
                    EmoticonFace(
                      emoticon_face: '😎',
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text('Excellent', style: TextStyle(color: Colors.white),)
                  ],
                ),
                      
              ],), ],
              ),
            ),
            SizedBox(
              height: 25.0,
            ),
        
            
            Expanded(
              child: Container(
                padding: EdgeInsets.all(25.0),
                color: const Color.fromARGB(255, 209, 206, 206),
                child: Center(
                  child: Column(
                    children: [
                      // exercise heading
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Exercises',
                          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
                        ),
                          
                          Icon(Icons.more_horiz),
                        ],
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      //listview of exercises
                      Expanded
                      (
                        child: ListView(
                          children: [
                            Exercisetile(
                              icon: Icons.favorite,
                              exerciseName: 'Speaking Skills',
                              numberOfExercises: 10,
                              color: Colors.orange,
                            ),
                            Exercisetile(
                               icon: Icons.person,
                              exerciseName: 'Reading Skils',
                              numberOfExercises: 15,
                              color: Colors.blue,
                            ),
                            Exercisetile(
                               icon: Icons.star,
                              exerciseName: 'Writing Skills',
                              numberOfExercises: 10,
                              color: Colors.pink,
                              
                            ),
                          ],
                        ),
                      ),
                    ],                  
                  ),
                ),
              ),
            )
        
          ],
         ),
      ),
    );
  }
}