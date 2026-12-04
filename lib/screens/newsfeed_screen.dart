import 'package:flutter_villanueva_1/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        NewsfeedCard(
          userName: 'Shaun Henrich R. Villanueva',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          profileAsset: 'assets/images/gabo_profile.jpg',
        ),
        NewsfeedCard(
          userName: 'Vebric Godwin R. Villanueva',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          imageAsset: 'assets/images/gabo_post.jpg',
          profileAsset: 'assets/images/gabo_speaker.jpg',
        ),
      ],
    );
  }
}
