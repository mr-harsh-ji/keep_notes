import 'package:flutter/material.dart';

var keepDrawer = Drawer(
    backgroundColor: Color(0xff242929),
    child: ListView(
      children: [
        Padding(padding: const EdgeInsets.only(left: 22),
          child: Text("Google Keep", style: TextStyle(color: Colors.white),),
        ),
        SizedBox(height: 10,),

        ListTile(
          leading: Icon(Icons.lightbulb,color: Colors.white,),
          title: Text("Notes",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.notifications_none,color: Colors.white,),
          title: Text("Reminders",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.add,color: Colors.white,),
          title: Text("Create new label",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.archive_outlined,color: Colors.white,),
          title: Text("Archive",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.delete_forever_outlined,color: Colors.white,),
          title: Text("Delete",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.settings_outlined,color: Colors.white,),
          title: Text("Settings",style: TextStyle(color: Colors.white),),
        ),
        ListTile(
          leading: Icon(Icons.help_outline,color: Colors.white,),
          title: Text("Help & feedback",style: TextStyle(color: Colors.white),),
        ),

      ],
    )
);