import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  String user_id = Supabase.instance.client.auth.currentUser!.id;

  Widget tileNotifications(BuildContext context, dynamic docs) {
    return ListTile(
      
      leading: Icon(Icons.notifications, color: Colors.orange),
      title: Text(docs['title']),
      subtitle: Text(docs['body']),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Уведомления'),
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.popAndPushNamed(context, '/home');
          },
        ),
      ),

      body: StreamBuilder(
        stream: Supabase.instance.client
            .from('notifications')
            .stream(primaryKey: ['id'])
            .eq('user_id', user_id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(color: Colors.orange),
            );
          }

          var not = snapshot.data;
          return ListView.builder(
            itemCount: not!.length,
            itemBuilder: (context, index) {
              return tileNotifications(context, not[index]);
            },
          );
        },
      ),
    );
  }
}
