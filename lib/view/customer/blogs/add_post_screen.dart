import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../model/post.dart';
import '../../../utils/common_func.dart';
import '../../../utils/image_path.dart';
import '../../../viewmodel/post_viewmodel.dart';
import '../../common_view/custom_button.dart';

class AddPostScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _AddPostScreen();
}

class _AddPostScreen extends State<AddPostScreen> {
  PostViewModel postViewModel = PostViewModel();
  TextEditingController contentController = TextEditingController();
  FocusNode contentFocusNode = FocusNode();
  User? user;
  double _rating = 0.0; // Lưu trữ số sao người dùng chọn

  File? _image;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    user = FirebaseAuth.instance.currentUser;
  }

  Future getImage() async {
    var pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.deepOrangeAccent,
          centerTitle: true,
          title: const Text(
            "Đánh giá sản phẩm",
            style: TextStyle(color: Colors.white),
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: EdgeInsets.only(
              left: 16,
              top: 8,
              right: 16,
              bottom: MediaQuery.of(context).padding.bottom + 16),
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                      child: GestureDetector(
                    onTap: () async {
                      getImage();
                    },
                    child: _image == null
                        ? Image.asset(
                            ImagePath.imgImageUpload,
                            width: 64,
                            height: 64,
                          )
                        : Image.file(
                            _image!,
                            width: 64,
                            height: 64,
                          ),
                  )),
                  const SizedBox(height: 32),
                  TextFormField(
                    maxLines: null,
                    controller: contentController,
                    focusNode: contentFocusNode,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(8),
                      labelText: "Viết đánh giá",
                      fillColor: Colors.white,
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.orange, width: 2.0),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  RatingBar.builder(
                    initialRating: 0, // Mặc định là 0 sao
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: EdgeInsets.symmetric(horizontal: 2.0),
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      color: Colors.yellow,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating = rating; // Lưu số sao khi người dùng chọn
                      });
                    },
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomButton(
                        onPressed: () async {
                          if (contentController.text
                                  .toString()
                                  .trim()
                                  .isNotEmpty &&
                              _rating > 0) {
                            String content =
                                contentController.text.toString().trim();

                            // Tạo đối tượng Post với rating và các thông tin khác
                            Post post = Post(
                              id: UniqueKey().toString(),
                              image: '',
                              authorName: CommonFunc.getUsernameByEmail(
                                  user?.email ?? "Unknown user"),
                              authorEmail: user?.email ?? "Unknown user",
                              content: content,
                              createDate: DateTime.now().toString(),
                              updateDate: DateTime.now().toString(),
                              rating: _rating, // Lưu số sao người dùng đã chọn
                            );

                            // Thêm bài viết với hình ảnh
                            await postViewModel.addPost(
                                post: post, imageFile: _image);

                            // Quay lại màn hình trước
                            Navigator.of(context).pop();
                          } else {
                            Fluttertoast.showToast(
                                msg:
                                    "Vui lòng nhập đủ thông tin và chọn số sao.",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.black45,
                                textColor: Colors.white,
                                fontSize: 12.0);
                          }
                        },
                        text: "Thêm",
                        textColor: Colors.white,
                        bgColor: Colors.deepOrangeAccent),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
