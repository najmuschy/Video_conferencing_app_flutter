import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:video_conference_app/services/firestore_methods.dart';

class MeetingsHistory extends StatelessWidget {
  const MeetingsHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FireStoreMethods().meetingsHistory,
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: (snapshot.data as dynamic).docs.length,
            itemBuilder: (BuildContext context, int index) {
              return SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 1,
                  child: ListTile(
                    title: Text("RoomID: ${(snapshot.data as dynamic).docs[index]['roomName']}"),
                    subtitle: Text('CreatedAt : ${DateFormat('dd/MM/yyyy').format((snapshot.data as dynamic).docs[index]['createdAt'].toDate())}'),
                  ),
                ),
              );

            },
          );
        },
      ),
    );
  }
}
