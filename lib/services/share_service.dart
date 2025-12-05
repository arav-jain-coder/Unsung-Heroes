import 'package:flutter/foundation.dart'; // For debugPrint
import 'package:share_plus/share_plus.dart';

class ShareService {
  static final ShareService _instance = ShareService._internal();
  factory ShareService() => _instance;
  ShareService._internal();

  Future<void> shareText(String text) async {
    try {
      await Share.share(text);
    } catch (e) {
      debugPrint('Error sharing text: $e');
      rethrow;
    }
  }

  Future<void> shareWithSubject({
    required String text,
    required String subject,
  }) async {
    try {
      await Share.share(text, subject: subject);
    } catch (e) {
      debugPrint('Error sharing with subject: $e');
      rethrow;
    }
  }

  Future<void> shareFiles(
    List<String> filePaths, {
    String? text,
    String? subject,
  }) async {
    try {
      final xFiles = filePaths.map((path) => XFile(path)).toList();
      await Share.shareXFiles(
        xFiles,
        text: text,
        subject: subject,
      );
    } catch (e) {
      debugPrint('Error sharing files: $e');
      rethrow;
    }
  }

  Future<void> shareHeroPost({
    required String heroName,
    required String profession,
    required String story,
    String? imageUrl,
  }) async {
    final text = '''
🌟 Meet $heroName - $profession 🌟

$story

Shared via UnsungHeroes - Honoring the Backbone of Society
#UnsungHeroes #Respect #Dignity
    ''';

    try {
      // Simply share text for now as mixing file/text varies by platform
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing hero post: $e');
      rethrow;
    }
  }

  Future<void> shareProfessionInfo({
    required String title,
    required String description,
    required String respectTip,
  }) async {
    final text = '''
📚 Learn About: $title

$description

How to Show Respect:
$respectTip

Shared via UnsungHeroes App
#UnsungHeroes #Awareness #Respect
    ''';

    try {
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing profession info: $e');
      rethrow;
    }
  }

  Future<void> shareApp() async {
    const text = '''
🌟 Join me in honoring our Unsung Heroes! 🌟

Download the UnsungHeroes app to:
✨ Learn about the workers who keep our society running
🤝 Share stories of local heroes
💫 Make a real impact in your community

#UnsungHeroes #RespectEveryWorker
    ''';

    try {
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing app: $e');
      rethrow;
    }
  }

  Future<void> shareAchievement({
    required String badgeName,
    required String description,
  }) async {
    final text = '''
🏆 Achievement Unlocked! 🏆

I just earned the "$badgeName" badge on UnsungHeroes!

$description

Join me in honoring the backbone of our society!

#UnsungHeroes #Achievement #MakingADifference
    ''';

    try {
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing achievement: $e');
      rethrow;
    }
  }

  Future<void> shareCampaign({
    required String campaignName,
    required String description,
  }) async {
    final text = '''
📢 Join the Campaign: $campaignName

$description

Let's make a difference together!

Download UnsungHeroes app and join now!

#UnsungHeroes #Campaign #Community
    ''';

    try {
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing campaign: $e');
      rethrow;
    }
  }

  Future<void> shareImpactStats({
    required int totalSalutes,
    required int totalPosts,
    required int badgesEarned,
  }) async {
    final text = '''
📊 My UnsungHeroes Impact

👏 $totalSalutes Salutes Given
📝 $totalPosts Stories Shared
🏆 $badgesEarned Badges Earned

Making a difference, one story at a time!

#UnsungHeroes #Impact #Community
    ''';

    try {
      await shareText(text);
    } catch (e) {
      debugPrint('Error sharing impact stats: $e');
      rethrow;
    }
  }
}