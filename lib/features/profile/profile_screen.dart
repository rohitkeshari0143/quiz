import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codekameleon/extension/context_extension.dart';
import 'package:codekameleon/extension/datettime_extension.dart';
import 'package:codekameleon/helper/language_helper.dart';
import 'package:codekameleon/model/user_model.dart';
import 'package:codekameleon/preferences/preferences.dart';
import 'package:codekameleon/provider/user_provider.dart';
import 'package:codekameleon/widgets/photo_viewer.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../constant/app_strings.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.user});
  final UserModel? user;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserModel user;
  late bool isCurrentUser;

  bool isUploading = false;
  bool isEditingBio = false;
  final bioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    user = widget.user ?? UserProvider().user;
    bioController.text = user.bio;
    isCurrentUser = user.uid == FirebaseAuth.instance.currentUser?.uid;
  }

  @override
  void dispose() {
    bioController.dispose();
    super.dispose();
  }

  //TODO: add conditions based on current or other user
  Future<void> _pickImage(ImageSource source, UserProvider userProvider,
      ScaffoldMessengerState messenger) async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: source, imageQuality: 50);
      if (pickedFile == null) return;

      setState(() => isUploading = true);
      final imageFile = File(pickedFile.path);
      final downloadUrl = await userProvider.uploadProfilePicture(imageFile);

      if (downloadUrl != null) {
        final user = UserProvider().user.copyWith(imageUrl: downloadUrl);
        await UserProvider().updateUser(user);

        messenger.showSnackBar(
            const SnackBar(content: Text('Profile picture updated')));
      } else {
        messenger.showSnackBar(
            const SnackBar(content: Text('Upload failed. Please try again.')));
      }
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => isUploading = false);
    }
  }

  Future<void> _updateUserBio() async {
    final messenger = ScaffoldMessenger.of(context);

    setState(() {
      isEditingBio = !isEditingBio;
    });

    if (!isEditingBio && bioController.text.trim().isNotEmpty) {
      final user = UserProvider().user.copyWith(bio: bioController.text.trim());
      await UserProvider().updateUser(user);

      messenger.showSnackBar(const SnackBar(content: Text('Bio updated')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user ?? context.watch<UserProvider>().user;
    final size = MediaQuery.sizeOf(context);
    final colorScheme = context.colorScheme;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            _buildProfileImage(size: size, user: user),
            const SizedBox(height: 10),
            Text(user.name, style: const TextStyle(fontSize: 30)),
            const SizedBox(height: 10),
            _buildBioContainer(user: user),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: isCurrentUser
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildStatCard(
                    Icons.star_rounded,
                    AppStrings.progressPoints,
                    user.points.toString(),
                    Colors.amber.shade800,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildStatCard(
                    Icons.school_outlined,
                    AppStrings.language,
                    user.points.toString(),
                    colorScheme.onTertiaryContainer,
                  ),
                ),
                // _buildLanguageCard(size, colorScheme),
              ],
            ),
            const SizedBox(height: 20),
            _buildSectionHeader(
              context,
              colorScheme,
              AppStrings.myProfileTxt,
              Icons.data_object,
            ),
            _buildProfileDetails(user, colorScheme, context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage({required Size size, required UserModel user}) {
    final messenger = ScaffoldMessenger.of(context);
    final colorScheme = context.colorScheme;
    UserProvider userProvider = UserProvider();
    // UserModel user = userProvider.user;
    return Stack(
      children: [
        Hero(
          tag: AppStrings.profilePicTag,
          child: GestureDetector(
            onTap: () {
              if (!isUploading && (user.imageUrl ?? "").isNotEmpty) {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => PhotoScreen(image: user.imageUrl!)));
              }
            },
            child: CircleAvatar(
              radius: size.width / 4,
              backgroundColor: colorScheme.surfaceContainerHigh,
              backgroundImage: !isUploading && user.imageUrl != null
                  ? CachedNetworkImageProvider(user.imageUrl!)
                  : null,
              child: isUploading
                  ? const CircularProgressIndicator()
                  : (user.imageUrl ?? "").isEmpty
                      ? Icon(
                          Icons.person_4,
                          size: 100,
                          color: context.colorScheme.primary,
                        )
                      : null,
            ),
          ),
        ),
        if (isCurrentUser)
          Positioned(
            bottom: 10,
            right: 10,
            child: InkWell(
              onTap: isUploading
                  ? null
                  : () => _showImageSourceActionSheet(
                      context, userProvider, messenger),
              child: CircleAvatar(
                radius: 23,
                backgroundColor: isUploading
                    ? colorScheme.surfaceContainerHighest
                    : colorScheme.surface,
                child:
                    Icon(Icons.camera_alt, color: context.colorScheme.primary),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _showImageSourceActionSheet(BuildContext context,
      UserProvider userProvider, ScaffoldMessengerState messenger) async {
    await showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery, userProvider, messenger);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera, userProvider, messenger);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBioContainer({required UserModel user}) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: bioController,
            autofocus: true,
            minLines: 1,
            maxLines: 5,
            enabled: isEditingBio,
            decoration: InputDecoration(
              filled: true,
              fillColor: context.colorScheme.primaryContainer,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              //hintText: 'Enter your bio',
            ),
          ),
        ),
        if (isCurrentUser)
          IconButton(
            icon: Icon(isEditingBio ? Icons.check : Icons.edit_outlined),
            onPressed: isUploading ? null : _updateUserBio,
          ),
      ],
    );
  }

  Widget _buildStatCard(
    IconData icon,
    String label,
    String value,
    Color iconColor,
  ) {
    return Container(
      height: 130,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: iconColor),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          if (label == AppStrings.progressPoints)
            Text(
              value,
              style: GoogleFonts.loversQuarrel(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: context.colorScheme.tertiary,
              ),
            ),
          if (label == AppStrings.language && user.recentLanguage != null)
            Image.asset(
              LanguageHelper.getLanguageFromName(user.recentLanguage!)
                  .largeIcon,
              height: 70,
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, ColorScheme colorScheme,
      String title, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainer,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16), bottom: Radius.circular(4)),
          ),
          child: Row(
            children: [
              Icon(icon),
              const SizedBox(width: 12),
              Text(title,
                  style: GoogleFonts.quicksand(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Divider(height: 2, color: colorScheme.surface),
      ],
    );
  }

  Widget _buildProfileDetails(
      UserModel user, ColorScheme colorScheme, BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(4), bottom: Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _profileInfoRow(
              context, AppStrings.assignName, user.name, colorScheme.primary),
          if (isCurrentUser)
            _profileInfoRow(context, AppStrings.assignEmail, user.email,
                colorScheme.primary),
          _profileInfoRow(context, AppStrings.assignPoints,
              user.points.toString(), colorScheme.tertiary),
          _profileInfoRow(context, AppStrings.assignOnline,
              user.isOnline.toString(), colorScheme.tertiary),
          _profileInfoRow(context, AppStrings.assignStatus, AppStrings.active,
              colorScheme.tertiary),
          _profileInfoRow(context, AppStrings.lastSeenAt,
              user.lastSeenAt.toFullDateTimeFormat(), colorScheme.secondary),
          _profileInfoRow(context, AppStrings.registeredAt,
              user.registeredAt.toFullDateTimeFormat(), colorScheme.secondary),
          _profileInfoRow(
              context, AppStrings.assignBio, user.bio, colorScheme.primary),
        ],
      ),
    );
  }

  Widget _profileInfoRow(
      BuildContext context, String label, String value, Color valueColor) {
    final colorScheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurface.withValues(alpha: 0.8))),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value,
                style: TextStyle(
                    fontSize: 16,
                    color: valueColor,
                    fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}
