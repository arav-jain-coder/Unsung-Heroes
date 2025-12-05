import '../models/local_hero_post.dart';
import '../../core/enums/post_status.dart';

class DummyFeaturedPosts {
  static List<LocalHeroPost> getPosts() {
    return [
      LocalHeroPost(
        id: 'featured_rosalind_franklin',
        userId: 'system',
        userName: 'UnsungHeroes Team',
        userAvatarUrl: null,
        heroName: 'Rosalind Franklin',
        profession: 'X-ray Crystallographer / Scientist',
        story:
            'Rosalind Franklin\'s precise X-ray diffraction images of DNA (Photo 51) were critical to discovering the double helix structure. '
            'Despite her foundational contribution, she was left out of the Nobel Prize and only later recognized as a key architect of modern genetics.',
        // Use a stable placeholder image
        imageUrl: 'https://picsum.photos/id/1011/800/500',
        salutes: 0, // ✅ Start at 0
        salutedByUsers: const [],
        commentsCount: 0,
        status: PostStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      LocalHeroPost(
        id: 'featured_chuck_feeney',
        userId: 'system',
        userName: 'UnsungHeroes Team',
        userAvatarUrl: null,
        heroName: 'Chuck Feeney',
        profession: 'Entrepreneur / Philanthropist',
        story:
            'Chuck Feeney quietly gave away his entire fortune of 8 billion dollars while living a simple, almost anonymous life. '
            'He funded public health, education, and peace-building projects around the world, proving that real generosity doesn\'t need a spotlight.',
        imageUrl: 'https://picsum.photos/id/1012/800/500',
        salutes: 0, // ✅
        salutedByUsers: const [],
        commentsCount: 0,
        status: PostStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      LocalHeroPost(
        id: 'featured_ignaz_semmelweis',
        userId: 'system',
        userName: 'UnsungHeroes Team',
        userAvatarUrl: null,
        heroName: 'Ignaz Semmelweis',
        profession: 'Physician / Public Health Pioneer',
        story:
            'Ignaz Semmelweis discovered that simply washing hands with chlorinated water dramatically reduced deaths in maternity wards. '
            'He was mocked and ignored in his time, but his idea became the foundation of modern infection control.',
        imageUrl: 'https://picsum.photos/id/1013/800/500',
        salutes: 0, // ✅
        salutedByUsers: const [],
        commentsCount: 0,
        status: PostStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      LocalHeroPost(
        id: 'featured_barefoot_engineers',
        userId: 'system',
        userName: 'UnsungHeroes Team',
        userAvatarUrl: null,
        heroName: 'Barefoot College Solar Grandmothers',
        profession: 'Solar Engineers / Community Leaders',
        story:
            'Barefoot College trains rural grandmothers from across the Global South to become solar engineers—many of whom cannot read or write. '
            'They return to their villages to electrify homes, empower communities, and prove that age, gender, or literacy should never limit potential.',
        imageUrl: 'https://picsum.photos/id/1014/800/500',
        salutes: 0, // ✅
        salutedByUsers: const [],
        commentsCount: 0,
        status: PostStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }
}