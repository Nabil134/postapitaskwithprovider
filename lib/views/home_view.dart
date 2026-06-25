import 'package:flutter/material.dart';
import 'package:postapitask/components/custom_textfield.dart';
import 'package:postapitask/models/post_model.dart';
import 'package:postapitask/providers/post_provider.dart';
import 'package:postapitask/providers/user_provider.dart';
import 'package:postapitask/services/dialog_service.dart';
import 'package:postapitask/utils/app_colors.dart';
import 'package:postapitask/utils/routes_name.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../utils/utils.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  TextEditingController titleController = TextEditingController();
  TextEditingController bodyController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    // Fetch posts after UI is ready
    Future.microtask(() {
      Provider.of<PostProvider>(context, listen: false).fetchPosts(context);
    });
  }

  // buildShimmerCard
  Widget buildShimmerCard(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      period: const Duration(milliseconds: 1200),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
        child: ListTile(
contentPadding: EdgeInsets.symmetric(horizontal: 12,vertical: 14),
          leading: CircleAvatar(radius: 28,backgroundColor: AppColors.whiteColor,),
          title: Container(
            height: 12,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          subtitle:Align(
            alignment: Alignment.centerLeft,
            child: Container(
              height: 10,
              width: MediaQuery.of(context).size.width*0.5,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
      ),
    );
  }
  //buildShimmerCard

  /*addPostDialog start here*/
  void addPostDialog(){
    showDialog(context: context, builder: (context) {
      titleController.clear();
      bodyController.clear();
      final postProvider= Provider.of<PostProvider>(context,listen: false);
      return Dialog(

          backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Form(
          key: postProvider.formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              CustomTextField(
                controller: titleController,
                  validator: (value){
                  if(value==null || value.trim().isEmpty){
                    return "Title is required";
                  }
                  if(value.trim().length<3){
                    return "At least 3 characters";
                  }
                  return null;
                  },
                  hintText: "Enter Post Title"),
              CustomTextField(
                controller: bodyController,
                  validator: (value){
                    if(value==null || value.trim().isEmpty){
                      return "Body is required";
                    }
                    if(value.trim().length<5){
                      return "At least 5 characters";
                    }
                    return null;
                  },
                  hintText: "Enter Post Body"),
                const SizedBox(height: 25,),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.redColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: ()=>Navigator.pop(context,false), child: const Text("Cancel",style: TextStyle(color: AppColors.whiteColor),),),
                  ),
                  SizedBox(width: 12,),
                  Expanded(child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blackColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed:() async {
                      if(postProvider.formKey.currentState!.validate()){

final title = titleController.text.trim();
final body = bodyController.text.trim();
                        bool success= await postProvider.addPost({
                          "title":title,
                          "body":body,
                          "userId":1,
                        });
                        Navigator.pop(context);
                        if(mounted){
                          Utils.snackBar(success?"Post Added Successfully":"Failed To Add Post", context);
                        }

                      }
                    }, child: const Text("Add Post",style: TextStyle(
                    color: AppColors.whiteColor,
                  ),),),),
                ],),
            ],),
          ),
        ),
      );
    },);
  }
  /*addPostDialog end here*/
  /*editPostDialog start here*/
  void editPostDialog(PostModel post){
    showDialog(context: context, builder:(context) {
      titleController.text = post.title??"";
      bodyController.text= post.body??"";
      final postProvider= Provider.of<PostProvider>(context,listen: false);
      return Dialog(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomTextField(
                  controller: titleController,
                    hintText: "Edit Title",
                  validator: (value){
                    if(value==null || value.trim().isEmpty){
                      return "Title is required";
                    }
                    if(value.trim().length<3){
                      return "At least 3 characters";
                    }
                    return null;
                  },
                ),
                CustomTextField(
                  controller: bodyController,
                    hintText: "Edit Body",
                  validator: (value){
                    if(value==null || value.trim().isEmpty){
                      return "Body is required";
                    }
                    if(value.trim().length<5){
                      return "At least 5 characters";
                    }
                    return null;
                  },
                ),
SizedBox(height: 25,),
Row(children: [
  Expanded(
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.redColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: ()=>Navigator.pop(context,false), child: const Text("Cancel",style: TextStyle(color: AppColors.whiteColor),),),
  ),
  const SizedBox(width: 10,),
  Expanded(child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.blackColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    onPressed: () async {
      if(formKey.currentState!.validate()){
        final success= await postProvider.updatePost(post.id!, {
          "title":titleController.text.trim(),
          "body":bodyController.text.trim(),
          "userId":1,
        });

        if(success){
          Utils.snackBar("Post Updated Successfully", context);
          Navigator.pop(context);
          titleController.clear();
          bodyController.clear();
        }
        else{
          Utils.flushBarErrorMessage("Post Updated  Failed ", context);
        }

      }
    }, child: const Text("Update",style: TextStyle(color: AppColors.whiteColor),),),),
],),
              ],),
          ),
        ),
      );
    },);
  }
  /*editPostDialog end here*/
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    bodyController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final UserProvider userProvider =
    Provider.of<UserProvider>(context, listen: false);
    final postProvider = Provider.of<PostProvider>(context);

    return Scaffold(
      /*FloatingActionButton start here*/
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: (){
          addPostDialog();
          
        },
      ),
      /*FloatingActionButton end here*/
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: const Text("Home"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              bool shouldLogout =
              await DialogService.showDialogLogOut(context);
              if (shouldLogout) {
                await userProvider.removeToken();
                Navigator.pushNamedAndRemoveUntil(
                    context, RoutesName.login, (route) => false);
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
         await postProvider.refreshPosts(context);
        },
        child: postProvider.isLoading
            ? ListView.builder(
          itemCount: 6, // number of shimmer cards
          itemBuilder: (context, index) {
            // Add a tiny delay for stagger effect
            return buildShimmerCard(context);
          },
        )
            : ListView.builder(
          itemCount: postProvider.posts.length,
          physics: AlwaysScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final post = postProvider.posts[index];
            return Card(
              margin:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: (){
                      editPostDialog(post);
                    }, icon: Icon(Icons.edit,color: AppColors.redColor,),),
                    IconButton(onPressed: () async {
                      bool success=await postProvider.deletePost(post.id!);
                      if(success){
                        Utils.snackBar("Post Delete Successfully", context);
                      }
                      else{
                        Utils.snackBar("Delete Failed", context);
                      }
                    },icon: Icon(Icons.delete,color: AppColors.redColor,),),
                  ],
                ),
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryColor,
                  child: Text(post.id.toString()),
                ),
                title: Text(post.title.toString()),
                subtitle: Text(
                  post.body.toString(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}