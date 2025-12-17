import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mydiary/createpage.dart';
import 'package:mydiary/db.dart';
import 'package:mydiary/diary.dart';
import 'package:mydiary/viewdiarypage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Diary> diaryList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MyDiary', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 35, 127, 173),
        
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreatePage()),
          );
        },
        backgroundColor: const Color.fromARGB(255, 35, 127, 173),
        child: Icon(Icons.add, color: Colors.white)
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: diaryList.length,
                itemBuilder: (context, index) {
                  final diary = diaryList[index];
                  DateTime date = DateTime.parse(diary.date);
                  DateFormat formatter = DateFormat('MMM d yyyy, h:mm a');
                  String formattedDate = formatter.format(date);
                  return GestureDetector(
                    onLongPress: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Delete Diary'),
                          content: Text('Are you sure you want to delete this diary?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                final dbHelper = DatabaseHelper();
                                await dbHelper.delete(diary.id);
                                if (!mounted) return;
                                Navigator.pop(context);
                                loadData();
                              },
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: ListTile(
                      leading: (diary.imagename == '')
                      ? null
                      : Image.file(
                        File(diary.imagename),
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(diary.title),
                      subtitle: Text(formattedDate),
                      trailing: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ViewDiaryPage(diary: diary)),
                          );
                        }, 
                        icon: Icon(Icons.arrow_circle_right_outlined))
                    ),
                  );
                },
              ),
            ),
          ],
        )
      ),
    );
  }

  void loadData() async {
    final dbHelper = DatabaseHelper();
    diaryList = await dbHelper.getAllDiaries();
    setState(() {});
  }
}