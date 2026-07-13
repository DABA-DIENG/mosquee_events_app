import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'firebase_options.dart';
import 'event.dart';
import 'event_detail_screen.dart';
import 'add_event_screen.dart';
import 'login_screen.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );


  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );

}



class MyApp extends StatelessWidget {

  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,


      title: 'Événements Religieux',


      theme: ThemeData(

        primarySwatch: Colors.teal,

        useMaterial3: true,

      ),


      home: const HomeScreen(),

    );

  }

}




class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(


        title: const Text(
          'Activités de la mosquée',
        ),



        actions: [


          StreamBuilder<User?>(

            stream: FirebaseAuth.instance.authStateChanges(),


            builder: (context, snapshot) {


              final user = snapshot.data;



              return IconButton(


                icon: Icon(

                  user == null

                      ? Icons.admin_panel_settings

                      : Icons.logout,

                ),



                onPressed: () async {



                  if (user == null) {


                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (context) =>
                        const LoginScreen(),


                      ),


                    );


                  } else {


                    await FirebaseAuth.instance.signOut();



                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(

                        content:
                        Text(
                          "Déconnexion réussie",
                        ),

                      ),

                    );


                  }


                },


              );


            },


          ),


        ],


      ),




      body: StreamBuilder<QuerySnapshot>(


        stream: FirebaseFirestore.instance

            .collection('events')

            .orderBy('date')

            .snapshots(),



        builder: (context, snapshot) {



          if (snapshot.hasError) {


            return Center(

              child: Text(

                "Erreur : ${snapshot.error}",

              ),

            );


          }




          if (snapshot.connectionState ==
              ConnectionState.waiting) {



            return const Center(

              child:
              CircularProgressIndicator(),

            );


          }




          final docs =
              snapshot.data?.docs ?? [];





          if (docs.isEmpty) {


            return const Center(


              child: Text(

                "Aucun événement pour le moment.",


                style:
                TextStyle(

                  fontSize: 18,

                ),

              ),


            );


          }




          final events = docs.map((doc) {


            return Event.fromFirestore(doc);


          }).toList();





          return ListView.builder(


            padding:
            const EdgeInsets.all(12),



            itemCount:
            events.length,



            itemBuilder:
                (context, index) {



              final event =
              events[index];



              final dateFormat =
              DateFormat(
                'dd/MM/yyyy à HH:mm',
              );




              return Card(


                elevation: 3,


                margin:
                const EdgeInsets.only(
                  bottom: 10,
                ),



                child: ListTile(



                  leading:
                  const Icon(

                    Icons.mosque,

                    color: Colors.teal,

                    size: 35,

                  ),




                  title: Text(

                    event.title,

                    style:
                    const TextStyle(

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),




                  subtitle: Text(

                    '${dateFormat.format(event.date)}\n'
                        '${event.location}',

                  ),




                  isThreeLine: true,





                  onTap: () {



                    Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder:
                            (context) =>

                            EventDetailScreen(

                              event: event,

                            ),


                      ),


                    );


                  },



                ),


              );



            },



          );



        },


      ),






      floatingActionButton:
      StreamBuilder<User?>(


        stream:
        FirebaseAuth.instance.authStateChanges(),



        builder:
            (context, snapshot) {



          if (!snapshot.hasData) {


            return const SizedBox();



          }




          return FloatingActionButton(



            backgroundColor:
            Colors.teal,




            child:
            const Icon(

              Icons.add,

              color:
              Colors.white,

            ),





            onPressed: () {



              Navigator.push(



                context,



                MaterialPageRoute(



                  builder:
                      (context) =>

                  const AddEventScreen(),



                ),



              );



            },


          );



        },


      ),


    );


  }


}