// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import '../../../model/post.dart';
import '../../../utils/image_path.dart';
import '../../../viewmodel/post_viewmodel.dart';
import '../../common_view/custom_button.dart';

class EditPostScreen extends StatefulWidget {
  Post post;

  EditPostScreen({required this.post});

  @override
  State<StatefulWidget> createState() => _EditPostScreen();
}

class _EditPostScreen extends State<EditPostScreen> {
  PostViewModel postViewModel = PostViewModel();
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  FocusNode titleFocusNode = FocusNode();
  FocusNode contentFocusNode = FocusNode();
  User? user;
  double _rating = 0.0;

  @override
  void initState() {
    super.initState();
    user = FirebaseAuth.instance.currentUser;
    loadPostData();
  }

  void loadPostData() {
    contentController.text = widget.post.content;
    _rating =
        widget.post.rating; // Lấy giá trị số sao từ Post và gán cho _rating
  }

  void reloadView() {
    setState(() {});
  }

  File? _image;
  final ImagePicker _picker = ImagePicker();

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
            "Chỉnh sửa",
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
              )),
          elevation: 0,
        ),
        body: Padding(
          padding: EdgeInsets.only(
              left: 16,
              top: 8,
              right: 16,
              bottom: MediaQuery.of(context).padding.bottom + 16),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                      child: GestureDetector(
                          onTap: () async {
                            print("pick image");
                            getImage();
                          },
                          child: postImage())),
                  const Padding(padding: EdgeInsets.only(top: 32)),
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
                    initialRating:
                        _rating, // Sử dụng _rating từ Post để hiển thị số sao đã chọn
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: EdgeInsets.symmetric(horizontal: 2.0),
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      size: 5,
                      color: Colors.yellow,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating =
                            rating; // Cập nhật giá trị _rating khi người dùng chọn sao
                      });
                    },
                  ),
                  const Padding(padding: EdgeInsets.only(top: 32)),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomButton(
                        onPressed: () async {
                          if (contentController.text
                              .toString()
                              .trim()
                              .isNotEmpty) {
                            String content =
                                contentController.text.toString().trim();

                            Post post = Post(
                              id: widget.post.id,
                              image: widget.post.image,
                              authorName: widget.post.authorName,
                              authorEmail: widget.post.authorEmail,
                              content: content,
                              createDate: widget.post.createDate,
                              updateDate: DateTime.now().toString(),
                              rating:
                                  _rating.toDouble(), // Lưu số sao chỉnh sửa
                            );

                            await postViewModel.updatePost(
                                post: post, imageFile: _image);
                            Navigator.of(context).pop();
                          } else {
                            Fluttertoast.showToast(
                                msg: "Vui lòng nhập đủ thông tin và số sao.",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                timeInSecForIosWeb: 1,
                                backgroundColor: Colors.black45,
                                textColor: Colors.white,
                                fontSize: 12.0);
                          }
                        },
                        text: "Cập nhật",
                        textColor: Colors.white,
                        bgColor: Colors.deepOrange),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget postImage() {
    if (_image == null && widget.post.image.isEmpty) {
      return Image.asset(
        ImagePath.imgImageUpload,
        width: 64,
        height: 64,
      );
    } else {
      if (_image != null) {
        return Image.file(
          _image!,
          width: 64,
          height: 64,
        );
      } else {
        return Image.network(
          widget.post.image,
          width: 64,
          height: 64,
        );
      }
    }
  }
}
