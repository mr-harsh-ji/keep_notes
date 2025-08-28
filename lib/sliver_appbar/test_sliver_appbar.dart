import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keep_notes/keep_note_modal.dart';

class TestSliverAppbar extends StatefulWidget {
  const TestSliverAppbar({super.key});

  @override
  State<TestSliverAppbar> createState() => _TestSliverAppbarState();
}

class _TestSliverAppbarState extends State<TestSliverAppbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.blue,
            leading: Icon(Icons.arrow_back_ios, color: Colors.white),
            expandedHeight: 400,
            pinned: true,
            floating: true,
            // snap: true,
            // collapsedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              // collapseMode: CollapseMode.pin,
              centerTitle: true,
              title: Text(
                "Whether Report",
                style: TextStyle(color: Colors.white),
              ),
              background: Image.network(
                "https://static.vecteezy.com/system/resources/thumbnails/046/939/969/small_2x/a-conceptual-image-of-white-clouds-and-green-lightning-representing-renewable-energy-from-storm-power-photo.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.all(10),
              height: 400,
              // color: Colors.blue,
              decoration: BoxDecoration(border: Border.all()),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [Text("Box 1"), Text("Box 2")],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              childCount: personalNote.length,
              (context, index) {
                final notes = personalNote[index];
                return ListTile(
                  leading: Icon(Icons.cloud),
                  title: Text(notes.title),
                  subtitle: Text(notes.subtitle),
                );
              },
            ),
          ),
          SliverGrid(
            delegate: SliverChildBuilderDelegate(childCount: 10, (
              context,
              index,
            ) {
              return Card(
                color: Colors.white,
                child: Center(child: Text("Item $index")),
              );
            }),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              childCount: personalNote.length,
                  (context, index) {
                final notes = personalNote[index];
                return ListTile(
                  leading: Icon(Icons.cloud),
                  title: Text(notes.title),
                  subtitle: Text(notes.subtitle),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
