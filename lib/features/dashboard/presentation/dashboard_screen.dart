import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../bloc/dashboard_bloc.dart';
import '../../quotation/presentation/quotation_list_screen.dart';
import '../../quotation/presentation/quotation_builder_screen.dart';
import '../../master_data/presentation/master_data_screen.dart';
import '../../../core/theme/theme_cubit.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _currentView = 'dashboard';

  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(DashboardLoadRequested());
  }

  void _onNavigationChanged(String view) {
    setState(() {
      _currentView = view;
    });
  }

  int _getSelectedIndex() {
    switch (_currentView) {
      case 'dashboard':
        return 0;
      case 'quotations':
        return 1;
      case 'create_quote':
        return 2;
      case 'master_data':
        return 3;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      bottomNavigationBar: !isDesktop
          ? NavigationBar(
              selectedIndex: _getSelectedIndex(),
              onDestinationSelected: (index) {
                switch (index) {
                  case 0:
                    _onNavigationChanged('dashboard');
                    break;
                  case 1:
                    _onNavigationChanged('quotations');
                    break;
                  case 2:
                    _onNavigationChanged('create_quote');
                    break;
                  case 3:
                    _onNavigationChanged('master_data');
                    break;
                }
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt_long_rounded),
                  label: 'Quotes',
                ),
                NavigationDestination(
                  icon: Icon(Icons.add_circle_outline_rounded),
                  label: 'Create',
                ),
                NavigationDestination(
                  icon: Icon(Icons.storage_rounded),
                  label: 'Data',
                ),
              ],
            )
          : null,
      body: Row(
        children: [
          // Sleek Minimal Sidebar
          if (isDesktop)
            _SleekSidebar(
              currentView: _currentView,
              onViewChanged: _onNavigationChanged,
            ),

          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Header (Transparent, sits on scaffold background)
                const _TopHeader(),

                // Nested Content Areas
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Middle Pane (Nested Rounded Container)
                      Expanded(
                        flex: 5,
                        child: Container(
                          margin: const EdgeInsets.only(
                            left: 12,
                            right: 12,
                            bottom: 24,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: _buildCurrentView(),
                        ),
                      ),

                      // Right Pane (Client Messages / Activity)
                      if (isDesktop)
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: const EdgeInsets.only(
                              right: 24,
                              bottom: 24,
                            ),
                            child: const _RightPaneContent(),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentView() {
    switch (_currentView) {
      case 'quotations':
        return const QuotationListScreen();
      case 'create_quote':
        return const QuotationBuilderScreen();
      case 'master_data':
        return const MasterDataScreen();
      case 'dashboard':
      default:
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            if (state is DashboardLoading || state is DashboardInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DashboardError) {
              return Center(child: Text('Error: ${state.message}'));
            } else if (state is DashboardLoaded) {
              return _PremiumDashboardContent(
                data: state,
                onViewChanged: _onNavigationChanged,
              );
            }
            return const SizedBox.shrink();
          },
        );
    }
  }
}

// ---------------------------------------------------------
// COMPONENT: Sleek Sidebar
// ---------------------------------------------------------
class _SleekSidebar extends StatelessWidget {
  final String currentView;
  final Function(String) onViewChanged;

  const _SleekSidebar({required this.currentView, required this.onViewChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          const SizedBox(height: 32),
          const Icon(Icons.menu, size: 28),
          const SizedBox(height: 60),
          _SidebarIcon(
            icon: Icons.home_rounded,
            isActive: currentView == 'dashboard',
            onTap: () => onViewChanged('dashboard'),
          ),
          const SizedBox(height: 32),
          _SidebarIcon(
            icon: Icons.receipt_long_rounded,
            isActive: currentView == 'quotations',
            onTap: () => onViewChanged('quotations'),
          ),
          const SizedBox(height: 32),
          _SidebarIcon(
            icon: Icons.add_circle_outline_rounded,
            isActive: currentView == 'create_quote',
            onTap: () => onViewChanged('create_quote'),
          ),
          const SizedBox(height: 32),
          _SidebarIcon(
            icon: Icons.storage_rounded,
            isActive: currentView == 'master_data',
            onTap: () => onViewChanged('master_data'),
          ),
          const SizedBox(height: 32),
          _SidebarIcon(
            icon: Icons.calendar_today_rounded,
            isActive: false,
            onTap: () {},
          ),
          const Spacer(),
          _SidebarIcon(
            icon: Icons.logout_rounded,
            isActive: false,
            onTap: () => context.read<AuthBloc>().add(AuthLogoutRequested()),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SidebarIcon extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _SidebarIcon({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? color.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}

// ---------------------------------------------------------
// COMPONENT: Top Header
// ---------------------------------------------------------
class _TopHeader extends StatelessWidget {
  const _TopHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Travel Admin Portfolio', style: theme.textTheme.headlineLarge),
          Row(
            children: [
              InkWell(
                onTap: () => context.read<ThemeCubit>().toggleTheme(),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    theme.brightness == Brightness.dark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_none, size: 20),
              ),
              const SizedBox(width: 24),
              const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  'https://api.dicebear.com/7.x/avataaars/png?seed=Admin',
                ),
              ),
              const SizedBox(width: 12),
              Text('Admin User', style: theme.textTheme.titleMedium),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// COMPONENT: Premium Middle Pane
// ---------------------------------------------------------
class _PremiumDashboardContent extends StatelessWidget {
  final DashboardLoaded data;
  final Function(String) onViewChanged;

  const _PremiumDashboardContent({
    required this.data,
    required this.onViewChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Ops Overview', style: theme.textTheme.headlineMedium),
              Row(
                children: [
                  Text('Pending', style: theme.textTheme.bodyMedium),
                  const SizedBox(width: 16),
                  Text(
                    'Active',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search & Filter
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search operations...',
                    hintStyle: theme.textTheme.bodyMedium,
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: theme.scaffoldBackgroundColor, // darker inner bg
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: theme.colorScheme.onSurfaceVariant.withValues(
                      alpha: 0.2,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text('Filter', style: theme.textTheme.bodyMedium),
                    const SizedBox(width: 8),
                    const Icon(Icons.filter_alt_outlined, size: 20),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Modern AI Text Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.1),
                  theme.colorScheme.secondary.withValues(alpha: 0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText:
                          'Describe the itinerary or paste text to generate a quotation instantly...',
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => onViewChanged('create_quote'),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Generate AI'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Key Metrics ▾', style: theme.textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 24),

          // Premium Cards Grid
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width < 1400 ? 2 : 2,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            shrinkWrap: true,
            childAspectRatio: 1.4,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _PremiumCard(
                glowColor: theme.colorScheme.secondary, // Teal
                date: 'Updated Just Now',
                title: 'Total Revenue',
                subtitle: 'YTD Earnings',
                value: '\$${(data.totalRevenue / 1000).toStringAsFixed(1)}k',
                progress: 0.8,
                trend: data.revenueTrend,
              ),
              _PremiumCard(
                glowColor: theme.colorScheme.tertiary, // Orange
                date: 'Live Tracker',
                title: 'Active Quotations',
                subtitle: 'In Pipeline',
                value: data.activeQuotations.toString(),
                progress: 0.4,
                trend: data.activeQuotationsTrend,
              ),
              _PremiumCard(
                glowColor: theme.colorScheme.error, // Pink/Red
                date: 'Resource Status',
                title: 'Active Guides',
                subtitle: 'On Assignment',
                value: data.activeGuides.toString(),
                progress: 0.6,
                trend: data.activeGuidesTrend,
              ),
              _PremiumCard(
                glowColor: theme.colorScheme.primary, // Blue
                date: 'Financials',
                title: 'Profit Margin',
                subtitle: 'Average KPI',
                value: '${data.profitMargin}%',
                progress: data.profitMargin / 100,
                trend: data.profitMarginTrend,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PremiumCard extends StatelessWidget {
  final Color glowColor;
  final String date;
  final String title;
  final String subtitle;
  final String value;
  final double progress;
  final String trend;

  const _PremiumCard({
    required this.glowColor,
    required this.date,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.progress,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme
            .scaffoldBackgroundColor, // Outer dark color for the card background
        borderRadius: BorderRadius.circular(32),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Full Card Linear Gradient Blend
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [glowColor.withValues(alpha: 0.15), Colors.transparent],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      date,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Icon(Icons.more_vert, size: 20),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.headlineMedium),
                    Text(subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Metric Value', style: theme.textTheme.bodySmall),
                        Text(
                          value,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: theme.colorScheme.surface,
                        valueColor: AlwaysStoppedAnimation<Color>(glowColor),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              trend.startsWith('-')
                                  ? Icons.trending_down
                                  : Icons.trending_up,
                              size: 16,
                              color: trend.startsWith('-')
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.secondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$trend vs last month',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// COMPONENT: Right Pane (Client Messages)
// ---------------------------------------------------------
class _RightPaneContent extends StatelessWidget {
  const _RightPaneContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Activity', style: theme.textTheme.headlineMedium),
            Row(
              children: const [
                Icon(Icons.search, size: 20),
                SizedBox(width: 16),
                Icon(Icons.more_vert, size: 20),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),
        Expanded(
          child: ListView(
            children: [
              _MessageItem(
                name: 'David',
                message:
                    'Hey tell me about progress of the Bangkok itinerary. Waiting for your response.',
                date: '21 July',
                avatarUrl:
                    'https://api.dicebear.com/7.x/avataaars/png?seed=David',
              ),
              _MessageItem(
                name: 'Stephanie',
                message:
                    'I got your first quotation. It was quite good. We can proceed with the booking.',
                date: '19 July',
                avatarUrl:
                    'https://api.dicebear.com/7.x/avataaars/png?seed=Stephanie',
                isActive: true,
              ),
              _MessageItem(
                name: 'William',
                message:
                    'I want some changes in the previous work you sent me. Waiting for your reply.',
                date: '17 July',
                avatarUrl:
                    'https://api.dicebear.com/7.x/avataaars/png?seed=William',
              ),
              _MessageItem(
                name: 'Alona',
                message:
                    'I am really impressed by your proposal. Keep doing great work.',
                date: '15 July',
                avatarUrl:
                    'https://api.dicebear.com/7.x/avataaars/png?seed=Alona',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MessageItem extends StatelessWidget {
  final String name;
  final String message;
  final String date;
  final String avatarUrl;
  final bool isActive;

  const _MessageItem({
    required this.name,
    required this.message,
    required this.date,
    required this.avatarUrl,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive ? null : Colors.transparent,
        gradient: isActive
            ? LinearGradient(
                colors: [
                  theme.colorScheme.secondary.withValues(alpha: 0.3),
                  Colors.transparent,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )
            : null,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(avatarUrl)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      isActive ? Icons.star : Icons.star_border,
                      size: 16,
                      color: isActive
                          ? Colors.white
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    date,
                    style: theme.textTheme.bodySmall?.copyWith(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
