import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_villanueva_1/constant.dart';
import 'package:flutter_villanueva_1/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

const Color _profileSurface = Color(0xFFF7F2F9);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 180.h,
                    child: Image.asset(
                      'assets/images/gabo_cover.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: -36,
                    left: 20.w,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 37.w,
                            backgroundImage: const AssetImage(
                              'assets/images/gabo_profile.jpg',
                            ),
                          ),
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: _profileSurface,
                            child: const Icon(
                              Icons.camera_alt,
                              size: 13,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 44.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Gab Villanueva',
                      fontSize: 16.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        CustomText(
                          text: '69M',
                          fontSize: 12.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 5.w),
                        CustomText(
                          text: 'Followers',
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 4.w),
                        Icon(Icons.circle, size: 3.sp, color: Colors.grey),
                        SizedBox(width: 4.w),
                        CustomText(
                          text: '420',
                          fontSize: 12.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 5.w),
                        CustomText(
                          text: 'Following',
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        SizedBox(
                          width: 82.w,
                          height: 34.h,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: _profileSurface,
                              foregroundColor: Colors.black87,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9),
                              ),
                            ),
                            child: CustomText(
                              text: 'Follow',
                              fontSize: 12.sp,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        SizedBox(
                          width: 82.w,
                          height: 34.h,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black87,
                              side: const BorderSide(color: Colors.black38),
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9),
                              ),
                            ),
                            child: CustomText(
                              text: 'Message',
                              fontSize: 12.sp,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              TabBar(
                indicatorColor: fbPrimary,
                labelColor: Colors.black87,
                unselectedLabelColor: Colors.black87,
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: const Color(0xFFECE6EF),
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 420.h,
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        _ProfilePostCard(
          caption: 'LFG',
          imageAsset: 'assets/images/gabo_post.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          _aboutTile('Work', 'Add your workplace', 'Share where you work'),
          _aboutTile(
            'Education',
            'Add your education',
            'Share where you studied',
          ),
          _aboutTile(
            'Interests',
            'Add your interests',
            'Share what you enjoy doing',
          ),
        ],
      ),
    );
  }

  Widget _aboutTile(String name, String post, String description) {
    return Card(
      margin: EdgeInsets.only(bottom: 10.h),
      child: ListTile(
        leading: const Icon(Icons.person),
        title: CustomText(
          text: name,
          fontSize: 16.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        subtitle: CustomText(
          text: '$post\n$description',
          fontSize: 13.sp,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _photos() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(10.w),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        const photos = [
          'assets/images/gabo_profile.jpg',
          'assets/images/gabo_post.jpg',
          'assets/images/gabo_speaker.jpg',
          'assets/images/gabo_cover.jpg',
        ];
        return Image.asset(photos[index], fit: BoxFit.cover);
      },
    );
  }
}

class _ProfilePostCard extends StatelessWidget {
  const _ProfilePostCard({required this.caption, required this.imageAsset});

  final String caption;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _profileSurface,
      elevation: 1,
      margin: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 6.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 13.w,
                  backgroundImage: const AssetImage(
                    'assets/images/gabo_profile.jpg',
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'Gab Villanueva',
                        fontSize: 13.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: 'Just now',
                            fontSize: 10.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Icon(Icons.public, size: 11.sp, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_horiz, size: 20.sp, color: Colors.black87),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(text: caption, fontSize: 12.sp, color: Colors.black),
            SizedBox(height: 8.h),
            AspectRatio(
              aspectRatio: 0.75,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(imageAsset, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 7.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _postAction(Icons.thumb_up, '0'),
                _postAction(Icons.mode_comment, 'Comment'),
                _postAction(Icons.share, 'Share'),
              ],
            ),
            SizedBox(height: 4.h),
            Row(
              children: [
                Icon(Icons.person, size: 18.sp, color: Colors.black87),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    height: 27.h,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 10.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: 'View comments',
              fontSize: 11.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _postAction(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      style: TextButton.styleFrom(
        foregroundColor: fbPrimary,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        minimumSize: Size(0, 30.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(icon, size: 15.sp),
      label: CustomText(text: label, fontSize: 10.sp, color: Colors.black87),
    );
  }
}
