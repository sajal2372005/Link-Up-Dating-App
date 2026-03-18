import 'dart:async';
import 'dart:io';
import 'package:dattingapp/homepage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:cloud_firestore/cloud_firestore.dart';

class ImagePage extends StatefulWidget {
  final String userId;

  const ImagePage({Key? key, required this.userId}) : super(key: key);

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
  File? _selectedImage;

  Future<void> _pickImagefromGallery() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile == null) {
      // User canceled the operation or there was an error
      return;
    }
    setState(() {
      _selectedImage = File(pickedFile.path);
    });

    CustomAlertBox(context, 'Selected Image', _selectedImage!);
  }

  Future<void> _pickImagefromCamera() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile == null) {
      // User canceled the operation or there was an error
      return;
    }
    setState(() {
      _selectedImage = File(pickedFile.path);
    });

    CustomAlertBox(context, 'Selected Image', _selectedImage!);
  }

  Future<void> CustomAlertBox(
      BuildContext context, String text, File imageFile) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(text),
          content: Image.file(imageFile),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                // Upload image to Firebase Storage
                uploadImage(imageFile);

                // Close the dialog
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => home(userId: widget.userId)),
                );
              },
              child: Text('Upload'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Future<void> CustomAlertBox2(BuildContext context, String text) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Alert'),
          content: Text(text),
          actions: <Widget>[
            TextButton(
              onPressed: () async {
                // Pause for 5 seconds
                await Future.delayed(Duration(seconds: 0));

                // After 5 seconds, navigate to home page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => home(userId: widget.userId)),
                );
              },
              child: Text('Skip'),
            ),
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('close'))
          ],
        );
      },
    );
  }

  Future<void> uploadImage(File imageFile) async {
    try {
      // Upload image to Firebase Storage
      firebase_storage.Reference ref = firebase_storage.FirebaseStorage.instance
          .ref()
          .child('user_images')
          .child('${widget.userId}.jpg');
      await ref.putFile(imageFile);

      // Get the download URL of the uploaded image
      String downloadURL = await ref.getDownloadURL();

      // Save the download URL in Firestore
      FirebaseFirestore.instance.collection('users').doc(widget.userId).update(
        {'imageURL': downloadURL},
      );

      // Navigate back or perform any other actions
    } catch (e) {
      print('Error uploading image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(223, 207, 195, 204),
              Color.fromARGB(102, 152, 99, 146),
              Color(0x66F25FB0),
              Color.fromARGB(102, 229, 7, 184),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 60, left: 25),
                  child: Text(
                    'Upload Photo',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 25, top: 10),
                  child: Text(
                    'Select a Content type',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ),

                //Button1
                Padding(
                  padding: EdgeInsets.only(right: 25, left: 25, top: 120),
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assests/photo11.png'),
                        fit: BoxFit.fitWidth,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    height: 150,
                    child: Padding(
                      padding: EdgeInsets.only(),
                      child: InkWell(
                        onTap: _pickImagefromCamera,
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 20, left: 20),
                                  child: Text(
                                    'Capture From',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 22,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 20),
                                  child: Text(
                                    'Camera',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                //button2
                Padding(
                  padding: EdgeInsets.only(right: 25, left: 25, top: 30),
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assests/photo22.png'),
                        fit: BoxFit.fitWidth,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    height: 150,
                    child: Padding(
                      padding: EdgeInsets.only(),
                      child: InkWell(
                        onTap: _pickImagefromGallery,
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 20, left: 20),
                                  child: Text(
                                    'Upload',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 22,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 20),
                                  child: Text(
                                    'Photo From Your Gallery',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 120, left: 50, right: 50),
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        CustomAlertBox2(context,
                                'If you skip, your profile will not be visible to others.')
                            .then((_) {
                          // Navigation code here
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                      ),
                      child: Text(
                        'SKIP',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: ImagePage(userId: ''),
  ));
}
