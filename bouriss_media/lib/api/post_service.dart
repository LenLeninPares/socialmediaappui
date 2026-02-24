class Post {
  final int id;
  final String username;
  final String userAvatar;
  final String caption;
  final String mediaType; // 'image' or 'video'
  final String mediaUrl;
  final int likes;
  final int comments;
  final String timestamp;
  final String? location;
  final List<String> tags;

  Post({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.caption,
    required this.mediaType,
    required this.mediaUrl,
    required this.likes,
    required this.comments,
    required this.timestamp,
    this.location,
    this.tags = const [],
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      username: json['username'] as String,
      userAvatar: json['userAvatar'] as String,
      caption: json['caption'] as String,
      mediaType: json['mediaType'] as String,
      mediaUrl: json['mediaUrl'] as String,
      likes: json['likes'] as int,
      comments: json['comments'] as int,
      timestamp: json['timestamp'] as String,
      location: json['location'] as String?,
      tags: List<String>.from(json['tags'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'userAvatar': userAvatar,
      'caption': caption,
      'mediaType': mediaType,
      'mediaUrl': mediaUrl,
      'likes': likes,
      'comments': comments,
      'timestamp': timestamp,
      'location': location,
      'tags': tags,
    };
  }
}

class MyDay {
  final int id;
  final String username;
  final String userAvatar;
  final String storyImage;
  final String timestamp;
  final bool viewed;

  MyDay({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.storyImage,
    required this.timestamp,
    this.viewed = false,
  });
}

class ApiService {
  // Mock API data - Replace with real API calls if needed
  static Future<List<Post>> fetchPosts() async {
    // Simulating API call delay
    await Future.delayed(const Duration(milliseconds: 300));

    return [
      Post(
        id: 1,
        username: 'james_cinema',
        userAvatar: 'https://i.pravatar.cc/150?img=1',
        caption: '🎬 Amazing action movie scene! Epic cinematography and stunning visual effects. This is what filmmaking is all about! #movie #cinema #action #filmmaking',
        mediaType: 'video',
        mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
        likes: 3421,
        comments: 456,
        timestamp: '2 hours ago',
        location: 'Hollywood, CA',
        tags: ['#movie', '#cinema', '#action'],
      ),
      Post(
        id: 2,
        username: 'sophia_photography',
        userAvatar: 'https://i.pravatar.cc/150?img=2',
        caption: '📸 Captured the perfect golden hour shot! The landscape is absolutely breathtaking. Nature never ceases to amaze me! #photography #nature #landscape #goldenhour',
        mediaType: 'image',
        mediaUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600&h=600&fit=crop',
        likes: 2156,
        comments: 342,
        timestamp: '4 hours ago',
        location: 'Colorado, USA',
        tags: ['#photography', '#nature', '#landscape'],
      ),
      Post(
        id: 3,
        username: 'chris_vlogging',
        userAvatar: 'https://i.pravatar.cc/150?img=3',
        caption: '🎥 New vlog is live! Behind the scenes of our latest project. Thanks for all the support! Don\'t forget to like and subscribe! #vlog #behindthescenes #content #creator',
        mediaType: 'video',
        mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
        likes: 1876,
        comments: 234,
        timestamp: '6 hours ago',
        location: 'New York, NY',
        tags: ['#vlog', '#creator', '#content'],
      ),
    ];
  }

  static Future<List<MyDay>> fetchMyDays() async {
    // Simulating API call delay
    await Future.delayed(const Duration(milliseconds: 200));

    return [
      MyDay(
        id: 1,
        username: 'emma_style',
        userAvatar: 'https://i.pravatar.cc/150?img=3',
        storyImage: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop',
        timestamp: '2 hours ago',
        viewed: false,
      ),
      MyDay(
        id: 2,
        username: 'john_fitness',
        userAvatar: 'https://i.pravatar.cc/150?img=4',
        storyImage: 'https://images.unsplash.com/photo-1571902943202-507ec2618e8f?w=100&h=100&fit=crop',
        timestamp: '3 hours ago',
        viewed: true,
      ),
      MyDay(
        id: 3,
        username: 'anna_travel',
        userAvatar: 'https://i.pravatar.cc/150?img=5',
        storyImage: 'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=100&h=100&fit=crop',
        timestamp: '5 hours ago',
        viewed: true,
      ),
      MyDay(
        id: 4,
        username: 'mike_kitchen',
        userAvatar: 'https://i.pravatar.cc/150?img=6',
        storyImage: 'https://images.unsplash.com/photo-1495609882645-326b5d6f6f8f?w=100&h=100&fit=crop',
        timestamp: '6 hours ago',
        viewed: false,
      ),
      MyDay(
        id: 5,
        username: 'lina_art',
        userAvatar: 'https://i.pravatar.cc/150?img=7',
        storyImage: 'https://images.unsplash.com/photo-1452587925148-ce544e77e70d?w=100&h=100&fit=crop',
        timestamp: '8 hours ago',
        viewed: false,
      ),
      MyDay(
        id: 6,
        username: 'david_sports',
        userAvatar: 'https://i.pravatar.cc/150?img=8',
        storyImage: 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=100&h=100&fit=crop',
        timestamp: '1 hour ago',
        viewed: false,
      ),
      MyDay(
        id: 7,
        username: 'rachel_music',
        userAvatar: 'https://i.pravatar.cc/150?img=9',
        storyImage: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=100&h=100&fit=crop',
        timestamp: '45 minutes ago',
        viewed: false,
      ),
      MyDay(
        id: 8,
        username: 'kevin_gaming',
        userAvatar: 'https://i.pravatar.cc/150?img=10',
        storyImage: 'https://images.unsplash.com/photo-1538481143235-abac5e91ccff?w=100&h=100&fit=crop',
        timestamp: '30 minutes ago',
        viewed: true,
      ),
      MyDay(
        id: 9,
        username: 'olivia_beauty',
        userAvatar: 'https://i.pravatar.cc/150?img=11',
        storyImage: 'https://images.unsplash.com/photo-1487412992651-9d1d08a669cd?w=100&h=100&fit=crop',
        timestamp: '20 minutes ago',
        viewed: false,
      ),
      MyDay(
        id: 10,
        username: 'tyler_nature',
        userAvatar: 'https://i.pravatar.cc/150?img=12',
        storyImage: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=100&h=100&fit=crop',
        timestamp: '10 minutes ago',
        viewed: false,
      ),
    ];
  }

  // Get single post by ID
  static Future<Post?> fetchPostById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final posts = await fetchPosts();
    try {
      return posts.firstWhere((post) => post.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get posts by username
  static Future<List<Post>> fetchPostsByUsername(String username) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final allPosts = await fetchPosts();
    return allPosts.where((post) => post.username == username).toList();
  }

  // Create a new post (mock)
  static Future<Post> createPost({
    required String username,
    required String caption,
    required String mediaType,
    required String mediaUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    return Post(
      id: DateTime.now().millisecondsSinceEpoch,
      username: username,
      userAvatar: 'avatar',
      caption: caption,
      mediaType: mediaType,
      mediaUrl: mediaUrl,
      likes: 0,
      comments: 0,
      timestamp: 'now',
    );
  }
}

