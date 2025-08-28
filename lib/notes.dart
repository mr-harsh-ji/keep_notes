import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:keep_notes/drawer_items.dart';

import 'keep_note_modal.dart';

class Notes extends StatefulWidget {
  const Notes({super.key, required void Function() onToggleTheme});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {

  // bool isDark = true;
  bool isGrid = true;


  Future<void> _refreshData() async{
    await Future.delayed(const Duration(microseconds: 500));
    setState(() {
      personalNote.shuffle();
    });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: keepDrawer,
      backgroundColor: Colors.black12,
      appBar: AppBar(
        backgroundColor: Color(0xff222626),
          iconTheme : IconThemeData(color: Colors.white),
          titleSpacing: 0,
        title: Text("Keep Notes",
          style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        actions: [
          IconButton(onPressed: () {
            setState(() {
              isGrid = !isGrid;
            });
          }, icon: isGrid ? Icon(Icons.grid_view): Icon(Icons.list),),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/harsh.jpg"),
            ),
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: isGrid ? buildGridView() : buildListView()),
      floatingActionButton: FloatingActionButton(onPressed: () {

      },
      child: Icon(Icons.add),
      ),

    );
  }

  Widget buildListView() {
    return ListView.builder(
      itemCount: personalNote.length,
      itemBuilder: (context, index) {
        final notes = personalNote[index];
        return Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey)
          ),
          margin: EdgeInsets.all(5),
          child: ListTile(
            leading: Icon(Icons.label,color: Colors.blueGrey,),
            title: Text(notes.title,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
            subtitle: Text(notes.subtitle,style: TextStyle(color: Colors.grey),),
          ),
        );
      }
    );
  }


Widget buildGridView(){
    return MasonryGridView.count(
        itemCount: personalNote.length,

        crossAxisCount: 2,
        itemBuilder: (context, index) {
          final gridNotes = personalNote[index];
          return Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey)
            ),
            margin: EdgeInsets.all(5),
            child: ListTile(
              title: Text(gridNotes.title,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
              subtitle: Text(gridNotes.subtitle,style: TextStyle(color: Colors.grey),),
            ),
          );
        },);
}

}
