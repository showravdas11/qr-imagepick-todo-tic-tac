import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyImagePicker extends StatefulWidget {
  const MyImagePicker({super.key});

  @override
  State<MyImagePicker> createState() => _MyImagePickerState();
}

class _MyImagePickerState extends State<MyImagePicker> {
  // final ImagePicker picker = ImagePicker();

  // File? image;

  // Image Select Function
  // Future<void> pickImage(ImageSource source) async {
  //   final XFile? selectedImage = await picker.pickImage(source: source);

  //   if (selectedImage != null) {
  //     setState(() {
  //       image = File(selectedImage.path);
  //     });
  //   }
  // }

  final ImagePicker picker = ImagePicker();

  File? image;

  Future<void> pickImage(ImageSource source) async {
    final XFile? selectedImage = await picker.pickImage(source: source);

    if (selectedImage != null) {
      setState(() {
        image = File(selectedImage.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("image Picker")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image Preview
              Container(
                width: 250,
                height: 250,
                color: Colors.grey.shade200,

                child: image == null
                    ? Icon(Icons.image, size: 100, color: Colors.grey)
                    : Image.file(image!, fit: BoxFit.cover),
              ),

              SizedBox(height: 25),

              // Camera Button
              ElevatedButton(
                onPressed: () {
                  pickImage(ImageSource.camera);
                },
                child: Text("Open Camera"),
              ),
              SizedBox(height: 30),
              // Gallery Button
              ElevatedButton(
                onPressed: () {
                  pickImage(ImageSource.gallery);
                },
                child: Text("Open Gallery"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
