import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Facebook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1877F2),
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1877F2),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();

    // Navigate to homepage after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFF1877F2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'f',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Arial',
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            FadeTransition(
              opacity: _fadeAnimation,
              child: const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1877F2)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final TextEditingController _postController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Mock data for stories
  final List<Map<String, String>> _stories = [
    {'name': 'Your Story', 'avatar': '👤'},
    {'name': 'John Doe', 'avatar': '👨'},
    {'name': 'Jane Smith', 'avatar': '👩'},
    {'name': 'Mike Johnson', 'avatar': '🧑'},
    {'name': 'Sarah Wilson', 'avatar': '👧'},
    {'name': 'Tom Brown', 'avatar': '👦'},
  ];

  // Mock data for posts
  List<Map<String, dynamic>> _posts = [
    {
      'name': 'John Doe',
      'avatar': '👨',
      'time': '2h',
      'content': 'Beautiful sunset today! 🌅',
      'image': null,
      'likes': 45,
      'comments': 12,
      'shares': 3,
      'isLiked': false,
      'commentList': [],
    },
    {
      'name': 'Jane Smith',
      'avatar': '👩',
      'time': '5h',
      'content': 'Just finished reading an amazing book! 📚',
      'image': null,
      'likes': 89,
      'comments': 23,
      'shares': 7,
      'isLiked': true,
      'commentList': [],
    },
    {
      'name': 'Mike Johnson',
      'avatar': '🧑',
      'time': '1d',
      'content': 'New project launch coming soon! Stay tuned. 🚀',
      'image': null,
      'likes': 156,
      'comments': 45,
      'shares': 18,
      'isLiked': false,
      'commentList': [],
    },
    {
      'name': 'Sarah Wilson',
      'avatar': '👧',
      'time': '2d',
      'content': 'Coffee and coding ☕💻',
      'image': null,
      'likes': 67,
      'comments': 8,
      'shares': 2,
      'isLiked': true,
      'commentList': [],
    },
  ];

  void _toggleLike(int index) {
    setState(() {
      _posts[index]['isLiked'] = !_posts[index]['isLiked'];
      if (_posts[index]['isLiked']) {
        _posts[index]['likes']++;
      } else {
        _posts[index]['likes']--;
      }
    });
  }

  void _addComment(int postIndex) {
    showDialog(
      context: context,
      builder: (context) {
        final commentController = TextEditingController();
        return AlertDialog(
          title: const Text('Add Comment'),
          content: TextField(
            controller: commentController,
            decoration: const InputDecoration(
              hintText: 'Write a comment...',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (commentController.text.trim().isNotEmpty) {
                  setState(() {
                    _posts[postIndex]['commentList'].add({
                      'name': 'You',
                      'avatar': '👤',
                      'text': commentController.text.trim(),
                    });
                    _posts[postIndex]['comments']++;
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Post'),
            ),
          ],
        );
      },
    );
  }

  void _sharePost(int index) {
    setState(() {
      _posts[index]['shares']++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Post shared!'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _createPost() {
    showDialog(
      context: context,
      builder: (context) {
        final postTextController = TextEditingController();
        return AlertDialog(
          title: const Text('Create Post'),
          content: TextField(
            controller: postTextController,
            decoration: const InputDecoration(
              hintText: "What's on your mind?",
              border: OutlineInputBorder(),
            ),
            maxLines: 5,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (postTextController.text.trim().isNotEmpty) {
                  setState(() {
                    _posts.insert(0, {
                      'name': 'You',
                      'avatar': '👤',
                      'time': 'Just now',
                      'content': postTextController.text.trim(),
                      'image': null,
                      'likes': 0,
                      'comments': 0,
                      'shares': 0,
                      'isLiked': false,
                      'commentList': [],
                    });
                  });
                  Navigator.pop(context);
                  _scrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                }
              },
              child: const Text('Post'),
            ),
          ],
        );
      },
    );
  }

  void _showStory(int index) {
    if (index == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Create your story'),
          duration: Duration(seconds: 1),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Viewing ${_stories[index]['name']}'s story"),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  void _showMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.refresh, color: Color(0xFF1877F2)),
                title: const Text('View Splash Screen'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const SplashScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Color(0xFF65676B)),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Settings')),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.help_outline, color: Color(0xFF65676B)),
                title: const Text('Help & Support'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Help & Support')),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Color(0xFF65676B)),
                title: const Text('Log Out'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logged out')),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _postController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: GestureDetector(
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const SplashScreen()),
            );
          },
          child: const Text(
            'facebook',
            style: TextStyle(
              color: Color(0xFF1877F2),
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF050505)),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Search'),
                  content: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Search Facebook',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.message, color: Color(0xFF050505)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Messenger')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Status Update Box
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: InkWell(
                onTap: _createPost,
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xFF1877F2),
                      child: Text('👤', style: TextStyle(fontSize: 24)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F2F5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "What's on your mind?",
                          style: TextStyle(
                            color: Color(0xFF65676B),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Action buttons for status update
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(Icons.videocam, 'Live', Colors.red, () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Go Live feature')),
                    );
                  }),
                  _buildActionButton(Icons.photo_library, 'Photo', Colors.green, () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Add Photo')),
                    );
                  }),
                  _buildActionButton(Icons.sentiment_satisfied, 'Feeling', Colors.orange, () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Add Feeling')),
                    );
                  }),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1),
            // Stories Section
            Container(
              height: 200,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: _stories.length,
                itemBuilder: (context, index) {
                  final story = _stories[index];
                  final isFirst = index == 0;
                  return GestureDetector(
                    onTap: () => _showStory(index),
                    child: Container(
                      width: 110,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 110,
                                height: 150,
                                decoration: BoxDecoration(
                                  gradient: isFirst
                                      ? null
                                      : LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.purple,
                                            Colors.orange,
                                          ],
                                        ),
                                  borderRadius: BorderRadius.circular(12),
                                  color: isFirst ? const Color(0xFFF0F2F5) : null,
                                ),
                                child: isFirst
                                    ? const Center(
                                        child: Icon(
                                          Icons.add_circle_outline,
                                          size: 40,
                                          color: Color(0xFF1877F2),
                                        ),
                                      )
                                    : Container(
                                        margin: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: Image.network(
                                            'https://via.placeholder.com/104x150',
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Center(
                                                child: Text(
                                                  story['avatar']!,
                                                  style: const TextStyle(fontSize: 50),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                              ),
                              if (!isFirst)
                                Positioned(
                                  top: 8,
                                  left: 8,
                                  child: CircleAvatar(
                                    radius: 18,
                                    backgroundColor: const Color(0xFF1877F2),
                                    child: Text(
                                      story['avatar']!,
                                      style: const TextStyle(fontSize: 20),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            story['name']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF050505),
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            // News Feed Posts
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                return _buildPost(_posts[index], index);
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          // Show different screens based on selection
          switch (index) {
            case 0:
              // Already on Home
              break;
            case 1:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Friends')),
              );
              break;
            case 2:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Watch')),
              );
              break;
            case 3:
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Marketplace')),
              );
              break;
            case 4:
              _showMenu();
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1877F2),
        unselectedItemColor: const Color(0xFF65676B),
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline),
            label: 'Watch',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: 'Marketplace',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF65676B),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPost(Map<String, dynamic> post, int index) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0xFF1877F2),
                  child: Text(
                    post['avatar'],
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post['name'],
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF050505),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            post['time'],
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF65676B),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.public,
                            size: 12,
                            color: Color(0xFF65676B),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_horiz, color: Color(0xFF65676B)),
                  onSelected: (value) {
                    switch (value) {
                      case 'save':
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Post saved')),
                        );
                        break;
                      case 'hide':
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Post hidden')),
                        );
                        break;
                      case 'report':
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Post reported')),
                        );
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'save',
                      child: Row(
                        children: [
                          Icon(Icons.bookmark_border, size: 20),
                          SizedBox(width: 8),
                          Text('Save post'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'hide',
                      child: Row(
                        children: [
                          Icon(Icons.visibility_off, size: 20),
                          SizedBox(width: 8),
                          Text('Hide post'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'report',
                      child: Row(
                        children: [
                          Icon(Icons.flag_outlined, size: 20),
                          SizedBox(width: 8),
                          Text('Report post'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Post Content
          if (post['content'] != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                post['content'],
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF050505),
                  height: 1.4,
                ),
              ),
            ),
          // Post Image (placeholder)
          if (post['image'] != null)
            Container(
              width: double.infinity,
              height: 200,
              color: const Color(0xFFE4E6EB),
              child: const Center(
                child: Icon(Icons.image, size: 50, color: Color(0xFF65676B)),
              ),
            ),
          // Post Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.thumb_up, size: 16, color: Color(0xFF1877F2)),
                    const SizedBox(width: 4),
                    Text(
                      '${post['likes']}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF65676B),
                      ),
                    ),
                  ],
                ),
                Text(
                  '${post['comments']} comments • ${post['shares']} shares',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF65676B),
                  ),
                ),
              ],
            ),
          ),
          // Comments Section
          if (post['commentList'] != null && (post['commentList'] as List).isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: const Color(0xFFF0F2F5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...(post['commentList'] as List).map<Widget>((comment) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: const Color(0xFF1877F2),
                            child: Text(
                              comment['avatar'],
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment['name'],
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF050505),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    comment['text'],
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF050505),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          const Divider(height: 1),
          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPostActionButton(
                  post['isLiked'] ? Icons.thumb_up : Icons.thumb_up_outlined,
                  'Like',
                  post['isLiked'] ? const Color(0xFF1877F2) : const Color(0xFF65676B),
                  () => _toggleLike(index),
                ),
                _buildPostActionButton(
                  Icons.comment_outlined,
                  'Comment',
                  const Color(0xFF65676B),
                  () => _addComment(index),
                ),
                _buildPostActionButton(
                  Icons.share_outlined,
                  'Share',
                  const Color(0xFF65676B),
                  () => _sharePost(index),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostActionButton(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
