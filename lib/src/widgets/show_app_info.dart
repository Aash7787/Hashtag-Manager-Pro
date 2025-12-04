import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/widgets/info_item.dart';

class ShowAppInfo extends StatelessWidget {
  const ShowAppInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          const SizedBox(height: 30),

          Text(
            'About Hashtag Manager',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'A powerful tool for content creators, marketers, and social media managers to efficiently manage hashtags and phrases.',
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).hintColor,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          InfoItem(icon: Icons.bolt, text: 'Smart hashtag extraction'),

          const SizedBox(height: 15),

          InfoItem(icon: Icons.sync, text: 'Real-time bidirectional sync'),

          const SizedBox(height: 15),

          InfoItem(
            icon: Icons.visibility,
            text: 'Live preview with highlighting',
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withOpacity(0.1),
              ),
              child: Text(
                'Got it!',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
