import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';

class SocialPost {
  final String id;
  final String userId;
  final String username;
  final String userAvatar;
  final String imageUrl;
  final String caption;
  final List<String> tags;
  final int likes;
  final int comments;
  final String timeAgo;
  final bool isLiked;
  final bool isFollowing;

  SocialPost({
    required this.id,
    required this.userId,
    required this.username,
    required this.userAvatar,
    required this.imageUrl,
    required this.caption,
    required this.tags,
    required this.likes,
    required this.comments,
    required this.timeAgo,
    this.isLiked = false,
    this.isFollowing = false,
  });
}

class SocialFeedScreen extends StatefulWidget {
  final Function(SocialPost)? onPostLike;
  final Function(SocialPost)? onPostComment;
  final Function(SocialPost)? onPostShare;
  final Function(String)? onUserFollow;
  final Function(String)? onTagTap;
  final VoidCallback? onBack; // added

  const SocialFeedScreen({
    Key? key,
    this.onPostLike,
    this.onPostComment,
    this.onPostShare,
    this.onUserFollow,
    this.onTagTap,
    this.onBack, // added
  }) : super(key: key);

  @override
  State<SocialFeedScreen> createState() => _SocialFeedScreenState();
}

class _SocialFeedScreenState extends State<SocialFeedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  final List<String> _feedTabs = ['Following', 'Trending', 'For You'];

  // Mock social posts data
  late List<SocialPost> _mockPosts;
  final Set<String> _likedPosts = {};
  final Set<String> _followingUsers = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _feedTabs.length, vsync: this);
    _initializeMockData();
  }

  void _initializeMockData() {
    _mockPosts = [
      SocialPost(
        id: '1',
        userId: 'user1',
        username: 'stylista_maya',
        userAvatar: 'https://example.com/avatar1.jpg',
        imageUrl: 'https://example.com/post1.jpg',
        caption: 'Perfect autumn vibes with this cozy oversized sweater! 🍂✨',
        tags: ['#AutumnStyle', '#CozyVibes', '#Oversized', '#Fashion'],
        likes: 142,
        comments: 23,
        timeAgo: '2h',
        isLiked: false,
        isFollowing: true,
      ),
      SocialPost(
        id: '2',
        userId: 'user2',
        username: 'fashion_alex',
        userAvatar: 'https://example.com/avatar2.jpg',
        imageUrl: 'https://example.com/post2.jpg',
        caption: 'Street style inspo from today\'s city walk 🏙️',
        tags: ['#StreetStyle', '#Urban', '#OOTD', '#Minimalist'],
        likes: 89,
        comments: 15,
        timeAgo: '4h',
        isLiked: true,
        isFollowing: false,
      ),
      SocialPost(
        id: '3',
        userId: 'user3',
        username: 'vintage_vibes',
        userAvatar: 'https://example.com/avatar3.jpg',
        imageUrl: 'https://example.com/post3.jpg',
        caption: 'Thrifted this amazing vintage blazer! Sustainable fashion is the way to go 🌱',
        tags: ['#Vintage', '#Thrifted', '#Sustainable', '#Blazer'],
        likes: 256,
        comments: 41,
        timeAgo: '6h',
        isLiked: false,
        isFollowing: true,
      ),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: widget.onBack,
              )
            : null,
        title: Text(
          'Style Feed',
          style: AppTextStyles.headlineSmall,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () {
              // Navigate to camera for new post
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Navigate to search
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.labelMedium,
          tabs: _feedTabs.map((tab) => Tab(text: tab)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _feedTabs.map((tab) => _buildFeedList()).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Create new post
        },
        backgroundColor: AppColors.primary,
        child: const Icon(
          Icons.add,
          color: AppColors.textOnPrimary,
        ),
      ),
    );
  }

  Widget _buildFeedList() {
    return RefreshIndicator(
      onRefresh: () async {
        // Refresh feed
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing8),
        itemCount: _mockPosts.length,
        itemBuilder: (context, index) {
          return _buildPostCard(_mockPosts[index]);
        },
      ),
    );
  }

  Widget _buildPostCard(SocialPost post) {
    final isLiked = _likedPosts.contains(post.id) || post.isLiked;
    final isFollowing = _followingUsers.contains(post.userId) || post.isFollowing;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacing16,
        vertical: AppConstants.spacing8,
      ),
      child: CustomCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Header
            Padding(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              child: Row(
                children: [
                  // User Avatar
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.neutral200,
                    child: const Icon(
                      Icons.person,
                      color: AppColors.neutral500,
                      size: AppConstants.iconSizeMedium,
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacing12),
                  // User Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.username,
                          style: AppTextStyles.titleMedium,
                        ),
                        Text(
                          post.timeAgo,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Follow Button
                  if (!isFollowing)
                    CustomButton(
                      text: 'Follow',
                      size: ButtonSize.small,
                      variant: ButtonVariant.outline,
                      onPressed: () => _toggleFollow(post.userId),
                    )
                  else
                    CustomButton(
                      text: 'Following',
                      size: ButtonSize.small,
                      variant: ButtonVariant.ghost,
                      onPressed: () => _toggleFollow(post.userId),
                    ),
                ],
              ),
            ),

            // Post Image
            Container(
              width: double.infinity,
              height: 300,
              color: AppColors.neutral100,
              child: const Center(
                child: Icon(
                  Icons.image,
                  size: AppConstants.iconSizeXLarge,
                  color: AppColors.neutral400,
                ),
              ),
            ),

            // Post Actions
            Padding(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Action Buttons
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _toggleLike(post),
                        child: AnimatedContainer(
                          duration: AppConstants.animationFast,
                          child: Icon(
                            isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked ? AppColors.error : AppColors.textSecondary,
                            size: AppConstants.iconSizeMedium,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacing20),
                      GestureDetector(
                        onTap: () => widget.onPostComment?.call(post),
                        child: const Icon(
                          Icons.chat_bubble_outline,
                          color: AppColors.textSecondary,
                          size: AppConstants.iconSizeMedium,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacing20),
                      GestureDetector(
                        onTap: () => widget.onPostShare?.call(post),
                        child: const Icon(
                          Icons.share_outlined,
                          color: AppColors.textSecondary,
                          size: AppConstants.iconSizeMedium,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.bookmark_border,
                        color: AppColors.textSecondary,
                        size: AppConstants.iconSizeMedium,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.spacing12),

                  // Likes Count
                  Text(
                    '${post.likes + (isLiked && !post.isLiked ? 1 : 0)} likes',
                    style: AppTextStyles.titleSmall,
                  ),

                  const SizedBox(height: AppConstants.spacing8),

                  // Caption
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodyMedium,
                      children: [
                        TextSpan(
                          text: '${post.username} ',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        TextSpan(text: post.caption),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppConstants.spacing8),

                  // Tags
                  if (post.tags.isNotEmpty)
                    Wrap(
                      spacing: AppConstants.spacing8,
                      runSpacing: AppConstants.spacing4,
                      children: post.tags.map((tag) {
                        return GestureDetector(
                          onTap: () => widget.onTagTap?.call(tag),
                          child: Text(
                            tag,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                  const SizedBox(height: AppConstants.spacing8),

                  // Comments
                  if (post.comments > 0)
                    GestureDetector(
                      onTap: () => widget.onPostComment?.call(post),
                      child: Text(
                        'View all ${post.comments} comments',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleLike(SocialPost post) {
    setState(() {
      if (_likedPosts.contains(post.id)) {
        _likedPosts.remove(post.id);
      } else {
        _likedPosts.add(post.id);
      }
    });
    widget.onPostLike?.call(post);
  }

  void _toggleFollow(String userId) {
    setState(() {
      if (_followingUsers.contains(userId)) {
        _followingUsers.remove(userId);
      } else {
        _followingUsers.add(userId);
      }
    });
    widget.onUserFollow?.call(userId);
  }
}
