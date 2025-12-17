import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mydiary/diary.dart';
import 'package:mydiary/homepage.dart';
import 'package:mydiary/db.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ViewDiaryPage extends StatefulWidget {
  final Diary diary;

  const ViewDiaryPage({super.key, required this.diary});

  @override
  State<ViewDiaryPage> createState() => _ViewDiaryPageState();
}

class _ViewDiaryPageState extends State<ViewDiaryPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  String? prevTitle;
  String? prevContent;
  File? prevImage;
  File? image;

  @override
  void initState() {
    super.initState();
    prevTitle = widget.diary.title;
    prevContent = widget.diary.content;
    prevImage = (widget.diary.imagename.isNotEmpty) ? File(widget.diary.imagename) : null;
    titleController.text = prevTitle!;
    contentController.text = prevContent!;
    image = prevImage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MyDiary', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 35, 127, 173),
        
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              if (image != prevImage ||
                  titleController.text != prevTitle ||
                  contentController.text != prevContent) {
                updateDiary();
              }
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }, icon: Icon(Icons.arrow_back)
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: Column(
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(5),
                        image: 
                          (image == null)
                          ? null
                          : DecorationImage(
                              image: FileImage(image!),
                              fit: BoxFit.cover,
                            ),
                      ),
                      child: SizedBox(
                            width: 150,
                            height: 150,
                            child: Visibility(
                              visible: image == null,
                              child: IconButton(
                                onPressed: pickImageDialog, 
                                icon: Icon(Icons.camera_alt_outlined, size: 50)),
                            ),
                          ),
                    ),
                    Visibility(
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      visible: image != null,
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: pickImageDialog, 
                            icon: Icon(Icons.image_search_sharp),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                image = null;
                              });
                            }, 
                            icon: Icon(Icons.delete)
                          ),
                        ],
                      )
                    )
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
                  child: TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      hint: Text(
                        'Enter Title',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
                      ),
                      border: UnderlineInputBorder(),
                      contentPadding: EdgeInsets.all(16),
                    ),
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), 
                  ),
                ),
              ),
            ],
          ),
          TextField(
            controller: contentController,
            decoration: InputDecoration(
              hint: Text(
                'Dear diary...',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(16),
            ),
            maxLines: null,
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }

  Future<int> updateDiary() async {
    if (titleController.text.trim().isEmpty) {} else {
      widget.diary.title = titleController.text.trim();
    }
    if (contentController.text.trim().isEmpty) {} else {
      widget.diary.content = contentController.text.trim();
    }
    if (image != null) {
      widget.diary.imagename = image!.path;
    } else {
      widget.diary.imagename = '';
    }
    final currentDate = DateTime.now();
    DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    String formattedDate = formatter.format(currentDate);
    widget.diary.date = formattedDate;

    final dbHelper = DatabaseHelper();
    return await dbHelper.update(widget.diary);
  }

  Future<void> openCamera() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      image = File(pickedFile.path);
      setState(() {});
    }
  }

  

  Future<void> openGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      image = File(pickedFile.path);
      setState(() {});
    }
  }

  void pickImageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Pick Image'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  openCamera();
                },
              ),
              ListTile(
                leading: Icon(Icons.image),
                title: Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  openGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }

}