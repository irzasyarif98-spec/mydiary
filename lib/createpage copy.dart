import 'package:flutter/material.dart';
import 'package:mydiary/homepage.dart';
import 'package:mydiary/db.dart';
import 'package:mydiary/diary.dart';
import 'package:intl/intl.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  String title = '';
  String content = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 35, 127, 173),
      body: Center(
        child: Container(
          alignment: Alignment.center,
          width: 300,
          height: 660,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }, 
                  icon: Icon(Icons.arrow_back)
                ),
                Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(5),
                      // image: 
                      //   (imageFiles.isEmpty && webImageFiles.isEmpty)
                      //   ? null
                      //   : DecorationImage(
                      //       image: kIsWeb
                      //           ? MemoryImage(webImageFiles[0])
                      //           : FileImage(imageFiles[0]),
                      //       fit: BoxFit.cover,
                      //     ),
                    ),
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: Visibility(
                        visible: true,
                        child: IconButton(
                          onPressed: () {
                            
                          }, 
                          icon: Icon(Icons.camera_alt_outlined, size: 50)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(),
                    labelText: 'Title',
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: contentController,
                  maxLines: 10,
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(),
                    labelText: 'Dear diary...',
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      print(saveDiary(createDiary()).toString());
                  
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    }, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 35, 127, 173)
                    ),
                    child: Text('Save', style: TextStyle(color: Colors.white),),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Future<void> cropImage() async {
  //   CroppedFile? croppedImage = await ImageCropper().cropImage(
  //     sourcePath: image!.path,
  //     aspectRatio: CropAspectRatio(ratioX: 3, ratioY: 4),
  //     uiSettings: [
  //       AndroidUiSettings(
  //         toolbarTitle: "Crop Image",
  //         toolbarColor: Colors.deepPurple,
  //         toolbarWidgetColor: Colors.white,
  //       ),
  //       IOSUiSettings(title: "Crop Image"),
  //     ],
  //   );

  //   if (croppedImage != null) {
  //     image = File(croppedImage.path);
  //     setState(() {});
  //   }
  // }

  Diary createDiary() {
    final currentDate = DateTime.now();
    DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
    String formattedDate = formatter.format(currentDate);
    title = titleController.text.trim();
    content = contentController.text.trim();
    return Diary(
      0,
      title,
      content,
      formattedDate,
      '',
    );
  }

  Future<int> saveDiary(Diary diary) async {
    final dbHelper = DatabaseHelper();
    return await dbHelper.insert(diary);
  }
}