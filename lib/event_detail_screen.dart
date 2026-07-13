import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'event.dart';
import 'edit_event_screen.dart';


class EventDetailScreen extends StatelessWidget {

  final Event event;


  const EventDetailScreen({
    super.key,
    required this.event,
  });



  Future<void> deleteEvent(BuildContext context) async {


    final confirm = await showDialog<bool>(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Supprimer l'événement",
          ),


          content: const Text(
            "Voulez-vous vraiment supprimer cet événement ?",
          ),


          actions: [


            TextButton(

              onPressed: () {

                Navigator.pop(context, false);

              },

              child: const Text(
                "Annuler",
              ),

            ),



            ElevatedButton(


              style: ElevatedButton.styleFrom(

                backgroundColor: Colors.red,

              ),


              onPressed: () {


                Navigator.pop(context, true);


              },


              child: const Text(

                "Supprimer",

              ),


            ),


          ],


        );


      },

    );



    if (confirm == true) {


      await FirebaseFirestore.instance

          .collection('events')

          .doc(event.id)

          .delete();



      if (context.mounted) {


        Navigator.pop(context);



        ScaffoldMessenger.of(context)
            .showSnackBar(


          const SnackBar(

            content:
            Text(
              "Événement supprimé",
            ),

          ),


        );


      }


    }


  }





  @override
  Widget build(BuildContext context) {


    final user =
        FirebaseAuth.instance.currentUser;



    return Scaffold(



      appBar: AppBar(


        title:
        const Text(
          "Détails événement",
        ),



        actions: [



          if (user != null)

            IconButton(


              icon:
              const Icon(
                Icons.edit,
              ),



              tooltip:
              "Modifier",



              onPressed: () {



                Navigator.push(



                  context,



                  MaterialPageRoute(



                    builder:
                        (context) =>

                        EditEventScreen(

                          event: event,

                        ),



                  ),



                );


              },



            ),



          if (user != null)

            IconButton(


              icon:
              const Icon(
                Icons.delete,
                color: Colors.red,
              ),



              tooltip:
              "Supprimer",



              onPressed: () {


                deleteEvent(context);


              },


            ),



        ],



      ),





      body: Padding(


        padding:
        const EdgeInsets.all(20),



        child:
        Column(



          crossAxisAlignment:
          CrossAxisAlignment.start,



          children: [



            Text(


              event.title,



              style:
              const TextStyle(


                fontSize: 26,

                fontWeight:
                FontWeight.bold,


              ),



            ),




            const SizedBox(
              height:20,
            ),





            Row(

              children: [


                const Icon(
                  Icons.calendar_month,
                  color: Colors.teal,
                ),


                const SizedBox(
                  width:10,
                ),


                Text(

                  "${event.date.day}/"
                      "${event.date.month}/"
                      "${event.date.year}",

                ),

              ],


            ),





            const SizedBox(
              height:15,
            ),




            Row(

              children: [


                const Icon(

                  Icons.location_on,

                  color:
                  Colors.teal,

                ),



                const SizedBox(
                  width:10,
                ),



                Text(
                  event.location,
                ),



              ],


            ),






            const SizedBox(
              height:25,
            ),





            const Text(

              "Description",

              style:
              TextStyle(

                fontSize:20,

                fontWeight:
                FontWeight.bold,

              ),

            ),





            const SizedBox(
              height:10,
            ),




            Text(

              event.description,

              style:
              const TextStyle(

                fontSize:16,

              ),

            ),



          ],


        ),


      ),


    );


  }


}