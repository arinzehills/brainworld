import 'package:brainworld/components/my_cachednetwork_image.dart';
import 'package:brainworld/components/my_networkimage.dart';
import 'package:brainworld/components/utilities_widgets/skeleton.dart';
import 'package:brainworld/models/user.dart';
import 'package:brainworld/services/auth_service.dart';
import 'package:flutter/material.dart';

class ProfileUserImage extends StatefulWidget {
  final String userId;
  const ProfileUserImage({super.key, required this.userId});
  @override
  State<ProfileUserImage> createState() => _ProfileUserImageState();
}

class _ProfileUserImageState extends State<ProfileUserImage> {
  late User? user;
  bool loading = false;

  @override
  void initState() {
    _getUserFromNet();
  }

  _getUserFromNet() async {
    setState(() => {loading = true});
    Future.delayed(const Duration(seconds: 4));
    var value = await AuthService().getAUser(widget.userId);
    setState(() => user = value);
    setState(() => {loading = false});
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: loading
            ? Skeleton(
                height: 85,
                width: 85,
              )
            : MyCachedNetworkImage(
                imgUrl: user!.profilePicture!,
                height: 85,
                isProfile: true,
                width: 85,
              ));
  }
}
