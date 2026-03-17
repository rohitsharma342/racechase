import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../config/routes.dart';
import '../providers/app_provider.dart';
import '../data/static_data.dart';
import '../widgets/car_card.dart';
import '../widgets/track_card.dart';
import '../widgets/leaderboard_item.dart';
import '../widgets/race_history_item.dart';
import '../widgets/notification_panel.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  bool _showNotifications = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context.read<AppProvider>().setSelectedTab(_tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleNotifications() {
    setState(() {
      _showNotifications = !_showNotifications;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppTheme.backgroundColor,
          body: Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    _buildHeader(context, provider),
                    _buildSearchBar(context, provider),
                    _buildTabBar(),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _buildMyRacesTab(context, provider),
                          _buildLeaderboardTab(context),
                          _buildDiscoverTab(context, provider),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_showNotifications)
                NotificationPanel(
                  notifications: provider.notifications,
                  onClose: _toggleNotifications,
                  onMarkAllRead: () => provider.markAllNotificationsAsRead(),
                ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.raceSetup),
            backgroundColor: AppTheme.primaryColor,
            icon: const Icon(Icons.play_arrow, color: AppTheme.backgroundColor),
            label: const Text(
              'Start Race',
              style: TextStyle(color: AppTheme.backgroundColor, fontWeight: FontWeight.bold),
            ),
          ).animate().scale(delay: 500.ms, duration: 400.ms, curve: Curves.elasticOut),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, AppProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, AppRoutes.userProfile),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.primaryColor, width: 2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      provider.currentUser.avatarUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppTheme.surfaceColor,
                        child: const Icon(Icons.person, color: AppTheme.primaryColor),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back,',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      provider.currentUser.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.monetization_on, color: AppTheme.primaryColor, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      '${provider.currentUser.coins}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Stack(
                children: [
                  IconButton(
                    onPressed: _toggleNotifications,
                    icon: const Icon(Icons.notifications_outlined),
                    color: AppTheme.textPrimary,
                  ),
                  if (provider.unreadNotificationCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${provider.unreadNotificationCount}',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.settings_outlined),
                color: AppTheme.textPrimary,
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0, duration: 400.ms);
  }

  Widget _buildSearchBar(BuildContext context, AppProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        onChanged: provider.setSearchQuery,
        decoration: InputDecoration(
          hintText: 'Search tracks and cars...',
          prefixIcon: const Icon(Icons.search, color: AppTheme.textSecondary),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    provider.setSearchQuery('');
                  },
                  icon: const Icon(Icons.clear, color: AppTheme.textSecondary),
                )
              : null,
        ),
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 400.ms);
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        labelColor: AppTheme.backgroundColor,
        unselectedLabelColor: AppTheme.textSecondary,
        tabs: const [
          Tab(text: 'My Races'),
          Tab(text: 'Leaderboard'),
          Tab(text: 'Discover'),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildMyRacesTab(BuildContext context, AppProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Races',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All', style: TextStyle(color: AppTheme.primaryColor)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...StaticData.raceHistory.asMap().entries.map((entry) {
            return RaceHistoryItem(race: entry.value)
                .animate()
                .fadeIn(delay: Duration(milliseconds: 100 * entry.key), duration: 400.ms)
                .slideX(begin: 0.2, end: 0, delay: Duration(milliseconds: 100 * entry.key), duration: 400.ms);
          }),
          const SizedBox(height: 24),
          Text(
            'Quick Stats',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  'Total Races',
                  '${provider.currentUser.totalRaces}',
                  Icons.flag,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  'Wins',
                  '${provider.currentUser.wins}',
                  Icons.emoji_events,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  'Best Time',
                  provider.currentUser.bestTime,
                  Icons.timer,
                ),
              ),
            ],
          ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: StaticData.leaderboard.length,
      itemBuilder: (context, index) {
        return LeaderboardItem(
          rank: StaticData.leaderboard[index]['rank'],
          name: StaticData.leaderboard[index]['name'],
          score: StaticData.leaderboard[index]['score'],
          avatarUrl: StaticData.leaderboard[index]['avatar'],
          isCurrentUser: StaticData.leaderboard[index]['name'] == StaticData.currentUser.name,
        ).animate().fadeIn(
          delay: Duration(milliseconds: 100 * index),
          duration: 400.ms,
        ).slideX(
          begin: 0.2,
          end: 0,
          delay: Duration(milliseconds: 100 * index),
          duration: 400.ms,
        );
      },
    );
  }

  Widget _buildDiscoverTab(BuildContext context, AppProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Featured Tracks',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.filteredTracks.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: index < provider.filteredTracks.length - 1 ? 16 : 0),
                  child: TrackCard(track: provider.filteredTracks[index])
                      .animate()
                      .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms)
                      .slideX(begin: 0.2, end: 0, delay: Duration(milliseconds: 100 * index), duration: 400.ms),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Available Cars',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: provider.filteredCars.length,
            itemBuilder: (context, index) {
              return CarCard(car: provider.filteredCars[index])
                  .animate()
                  .fadeIn(delay: Duration(milliseconds: 100 * index), duration: 400.ms)
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), delay: Duration(milliseconds: 100 * index), duration: 400.ms);
            },
          ),
        ],
      ),
    );
  }
}