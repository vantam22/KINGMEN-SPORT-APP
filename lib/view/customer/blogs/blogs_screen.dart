import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:giaydep_app/view/customer/blogs/post_item.dart';

import '../../../main.dart';
import '../../../model/status.dart';
import '../../../viewmodel/post_viewmodel.dart';
import 'add_post_screen.dart';

class BlogsScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _BlogsScreen();
}

class _BlogsScreen extends State<BlogsScreen> {
  PostViewModel postViewModel = PostViewModel();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      postViewModel.getAllPost();
      postViewModel.getBlossStream.listen((status) {
        if (status == Status.loading) {
        } else if (status == Status.completed) {
          if (mounted) {
            reloadView();
          }
        } else {}
      });
    });
  }

  static void goToAddPostScreen() {
    Navigator.push(
      navigationKey.currentContext!,
      MaterialPageRoute(builder: (context) => AddPostScreen()),
    );
  }

  void reloadView() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
          centerTitle: true,
          title: Text(
            'Đánh giá',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.deepOrangeAccent,
        ),
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.only(left: 0, top: 5, right: 0, bottom: 0),
          child: ContainedTabBarView(
            tabBarProperties: const TabBarProperties(
                height: 25,
                indicatorColor: Colors.orange,
                labelStyle: TextStyle(color: Colors.black, fontSize: 14)),
            tabs: const [
              Text('Tất cả đánh giá', style: TextStyle(color: Colors.black)),
              Text('Đánh giá của tôi', style: TextStyle(color: Colors.black))
            ],
            views: [allPostTab(), myPostTab()],
            onChange: (index) => print(index),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 14.6),
          child: FloatingActionButton(
            onPressed: goToAddPostScreen,
            child: Icon(Icons.add),
            tooltip: "Thêm đánh giá",
          ),
        ));
  }

  Widget allPostTab() {
    if (postViewModel.posts.isNotEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: postViewModel.posts.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return PostItem(post: postViewModel.posts[index]);
              },
            ),
          ),
        ],
      );
    } else {
      return const Center(child: Text("Không có bài viết."));
    }
  }

  Widget myPostTab() {
    if (postViewModel.myPosts.isNotEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: postViewModel.myPosts.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return PostItem(post: postViewModel.myPosts[index]);
              },
            ),
          ),
        ],
      );
    } else {
      return const Center(child: Text("Không có bài viết."));
    }
  }
}
