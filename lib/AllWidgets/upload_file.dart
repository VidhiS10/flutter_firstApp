import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

class UploadFile extends StatefulWidget {
  UploadFile({super.key});

  @override
  State<UploadFile> createState() => _UploadFileState();
}

class _UploadFileState extends State<UploadFile> {
  PlatformFile? pickedFile;

  Future selectFile() async{
    final res= await FilePicker.platform.pickFiles();

    if(res == null ) return;
    setState(() {
      pickedFile = res.files.first;
    });


  }

  Future uploadFile() async{

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("file picker"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: ()async{
              final result=await FilePicker.platform.pickFiles();
              if(result==null) return;

              final file=result.files.first;
              openFile(file);

              print('\n\nName: ${file.name} Bytes: ${file.bytes} Size: ${file.size} Path: ${file.path}\n\n');
            }, child: Text("Pick File & See")),
            if(pickedFile!=null)
              Container(
                height:200 ,
                width: 200,
                child:Image.file(File(pickedFile!.path!), fit: BoxFit.cover,),
              ),
            ElevatedButton(onPressed: selectFile, child: Text("Select File")),
            ElevatedButton(onPressed: uploadFile, child: Text("Upload File")),
          ],
        ),
      ),
    );
  }

  void openFile(PlatformFile file){
    OpenFile.open(file.path);
  }
}
