import '../models/local_hero_post.dart';

class DummyPosts {
  static List<LocalHeroPost> getPosts() {
    return [
      LocalHeroPost(
        id: '1',
        userId: 'user1',
        userName: 'Priya Sharma',
        userAvatarUrl: 'https://i.pravatar.cc/150?img=5',
        heroName: 'Ramesh Kumar',
        profession: 'Sanitation Worker',
        story:
            'Every morning at 5 AM, Ramesh starts his day cleaning our colony. Despite working in the scorching heat and pouring rain, I\'ve never seen him without a smile. Last week, he found my daughter\'s lost bracelet while cleaning and returned it to us. His dedication and honesty inspire me every day. He deserves our respect and gratitude.',
        imageUrl: 'https://picsum.photos/id/1/400/300',
        salutes: 156,
        salutedByUsers: ['user2', 'user3', 'user4'],
        commentsCount: 23,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      LocalHeroPost(
        id: '2',
        userId: 'user2',
        userName: 'Arjun Patel',
        userAvatarUrl: 'https://i.pravatar.cc/150?img=12',
        heroName: 'Lakshmi Devi',
        profession: 'Street Vendor',
        story:
            'Lakshmi aunty has been selling fresh vegetables near our building for 15 years. She knows every family\'s preferences and always saves the best produce for her regulars. When my mother was ill, she sent free vegetables for a week. Her kindness and entrepreneurial spirit are truly remarkable. Support your local vendors!',
        imageUrl: 'https://picsum.photos/id/2/400/300',
        salutes: 203,
        salutedByUsers: ['user1', 'user3'],
        commentsCount: 34,
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      ),
      LocalHeroPost(
        id: '3',
        userId: 'user3',
        userName: 'Meera Reddy',
        userAvatarUrl: 'https://i.pravatar.cc/150?img=9',
        heroName: 'Suresh Yadav',
        profession: 'Construction Daily Wager',
        story:
            'Suresh worked on our home renovation. Despite the challenging work, he maintained incredible attention to detail. He traveled 2 hours daily from his village. One day, he noticed a structural issue that could have been dangerous and insisted it be fixed properly. His integrity and skill saved us from potential disaster.',
        imageUrl: 'https://picsum.photos/id/3/400/300',
        salutes: 178,
        salutedByUsers: ['user1', 'user2'],
        commentsCount: 19,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      LocalHeroPost(
        id: '4',
        userId: 'user4',
        userName: 'Vikram Singh',
        userAvatarUrl: 'https://i.pravatar.cc/150?img=15',
        heroName: 'Geeta Ben',
        profession: 'Domestic Worker',
        story:
            'Geeta has been helping our family for 10 years. She\'s not just a worker, she\'s family. She helped raise my children with love and care. During the pandemic, she continued working despite risks to support her own family. Her dedication, honesty, and warmth have touched our lives deeply.',
        imageUrl: 'https://picsum.photos/id/4/400/300',
        salutes: 234,
        salutedByUsers: ['user1'],
        commentsCount: 41,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      LocalHeroPost(
        id: '5',
        userId: 'user5',
        userName: 'Anjali Verma',
        userAvatarUrl: 'https://i.pravatar.cc/150?img=20',
        heroName: 'Raju Bhai',
        profession: 'Delivery Personnel',
        story:
            'During heavy rains last month, Raju delivered my urgent medicine at midnight. He was completely drenched but refused to take extra money. He said, "Medicine is important, madam. Your health matters." His commitment to service over profit is truly heroic. These delivery heroes deserve our appreciation.',
        imageUrl: 'https://picsum.photos/id/5/400/300',
        salutes: 289,
        salutedByUsers: ['user2', 'user3', 'user4'],
        commentsCount: 52,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }
}