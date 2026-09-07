import 'package:flutter/material.dart';

void main() {
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Dashboard',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4338CA)),
        useMaterial3: true,
      ),
      home: const DashboardLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardLayout extends StatelessWidget {
  const DashboardLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;
    final isTablet = width >= 800 && width < 1200;
    final isDesktop = width >= 1200;

    return Scaffold(
      drawer: isMobile ? const Drawer(child: LeftSidebar()) : null,
      appBar: isMobile
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.black87),
              title: _buildSearchBar(),
            )
          : null,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMobile) const SizedBox(width: 250, child: LeftSidebar()),
          if (!isMobile) Container(width: 1, color: Colors.grey.shade200),
          Expanded(
            child: MainContent(isMobile: isMobile),
          ),
          if (isDesktop) Container(width: 1, color: Colors.grey.shade200),
          if (isDesktop) const SizedBox(width: 300, child: RightSidebar()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search Task ..',
          prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}

// ==========================================
// LEFT SIDEBAR
// ==========================================
class LeftSidebar extends StatelessWidget {
  const LeftSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Profile
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Firgia', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('Project Manager', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                ],
              )
            ],
          ),
          const SizedBox(height: 32),
          
          // Main Menu
          _buildNavItem(icon: Icons.home_rounded, title: 'Home', isSelected: true),
          _buildNavItem(icon: Icons.notifications_none_rounded, title: 'Notifications', badge: '99+'),
          _buildNavItem(icon: Icons.check_circle_outline_rounded, title: 'Task', badge: '20'),
          _buildNavItem(icon: Icons.settings_outlined, title: 'Settings'),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16.0),
            child: Divider(),
          ),
          
          // Team Members
          _buildTeamMember(initials: 'AK', name: 'Avril Kimberly', color: Colors.orange.shade100, textColor: Colors.orange.shade700),
          const SizedBox(height: 12),
          _buildTeamMember(initials: 'MG', name: 'Michael Greg', color: Colors.yellow.shade100, textColor: Colors.yellow.shade800),
          
          const SizedBox(height: 24),
          
          // Sub Menu
          _buildSubMenu(title: 'Directory', isSelected: true),
          _buildSubMenu(title: 'Onboarding'),
          _buildSubMenu(title: 'Offboarding'),
          _buildSubMenu(title: 'Time-off'),
          
          const Spacer(),
          Text('2021 Teamwork lisence', style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String title, bool isSelected = false, String? badge}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFEEF2FF) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? const Color(0xFF4338CA) : Colors.grey.shade600, size: 20),
          const SizedBox(width: 16),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? const Color(0xFF4338CA) : Colors.grey.shade700,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          const Spacer(),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
        ],
      ),
    );
  }

  Widget _buildTeamMember({required String initials, required String name, required Color color, required Color textColor}) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color,
          child: Text(initials, style: TextStyle(color: textColor, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 12),
        Text(name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        const Spacer(),
        Icon(Icons.more_horiz, color: Colors.grey.shade400),
      ],
    );
  }

  Widget _buildSubMenu({required String title, bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4338CA) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Icon(Icons.circle, size: 8, color: Colors.grey.shade400),
          const SizedBox(width: 12),
          Text(title, style: TextStyle(color: isSelected ? const Color(0xFF4338CA) : Colors.grey.shade600, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500)),
        ],
      ),
    );
  }
}

// ==========================================
// MAIN CONTENT
// ==========================================
class MainContent extends StatelessWidget {
  final bool isMobile;
  const MainContent({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFAFBFF),
      child: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          if (!isMobile) _buildHeader(),
          if (!isMobile) const SizedBox(height: 32),
          
          // Date Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('28 November 2021', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Text('1 of 5 completed', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 60,
                    child: LinearProgressIndicator(
                      value: 0.2,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal),
                    ),
                  )
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          
          // Horizontal Task Cards
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildTaskCard(
                  title: 'Determine meeting schedule',
                  tag: 'System Analyst',
                  date: '28 Nov',
                  duration: '49 Minutes',
                  color: const Color(0xFF0EA5E9),
                  isDone: true,
                ),
                _buildTaskCard(
                  title: 'Personal branding',
                  tag: 'Marketing',
                  date: '29 Nov',
                  duration: '3 Hours',
                  color: const Color(0xFFF43F5E),
                  isDone: true,
                ),
                _buildTaskCard(
                  title: 'UI UX',
                  tag: 'Design',
                  date: '30 Nov',
                  duration: '47 Hours',
                  color: const Color(0xFF9CA3AF),
                  isDone: true,
                ),
                _buildTaskCard(
                  title: 'Determine meeting schedule',
                  tag: 'System Analyst',
                  date: '1 Dec',
                  duration: '1 Hour',
                  color: const Color(0xFF6366F1),
                  isDone: false,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 40),
          
          // Weekly Task Header
          Row(
            children: [
              const Text('Weekly Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(foregroundColor: Colors.grey.shade600),
                child: const Text('Archive'),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 16),
                label: const Text('New'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4338CA),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          
          // Task List
          _buildListTask(icon: Icons.monitor, title: 'Slicing UI', subtitle: 'Programmer • edited 2 hours ago', iconColor: Colors.blueGrey),
          _buildListTask(icon: Icons.star, title: 'Personal branding', subtitle: 'Marketing • edited about a month ago', iconColor: Colors.amber),
          _buildListTask(icon: Icons.palette, title: 'UI UX', subtitle: 'Design', iconColor: Colors.blue),
          _buildListTask(icon: Icons.pie_chart, title: 'Determine meeting schedule', subtitle: 'System Analyst', iconColor: Colors.redAccent),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search Task ..',
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTaskCard({required String title, required String tag, required String date, required String duration, required Color color, required bool isDone}) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.2),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(tag, style: const TextStyle(color: Colors.white, fontSize: 10)),
          ),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.calendar_today, color: Colors.white70, size: 14),
              const SizedBox(width: 4),
              Text(date, style: const TextStyle(color: Colors.white70, fontSize: 11)),
              const Spacer(),
              const Icon(Icons.access_time, color: Colors.white70, size: 14),
              const SizedBox(width: 4),
              Text(duration, style: const TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 12),
          if (isDone)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_outline, color: color, size: 14),
                  const SizedBox(width: 4),
                  Text('Done', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            )
        ],
      ),
    );
  }

  Widget _buildListTask({required IconData icon, required String title, required String subtitle, required Color iconColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.orange.shade100,
            child: const Text('AF', style: TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// RIGHT SIDEBAR (CALENDAR)
// ==========================================
class RightSidebar extends StatelessWidget {
  const RightSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Calendar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Icon(Icons.calendar_month, color: Colors.black87),
            ],
          ),
          const SizedBox(height: 32),
          
          _buildTimelineDate('1 December'),
          _buildTimelineItem(time: '08:52', category: 'Marketing', title: '5 posts on instagram', color: Colors.pinkAccent),
          _buildTimelineItem(time: '09:52', category: 'Animation', title: 'Platform Concept', color: Colors.amber),
          
          const SizedBox(height: 24),
          _buildTimelineDate('3 December'),
          _buildTimelineItem(time: '03:52', category: 'Design', title: 'UI UX Marketplace', color: Colors.pinkAccent),
          _buildTimelineItem(time: '04:52', category: 'Marketing', title: 'Create Post For App', color: Colors.amber),
          
          const SizedBox(height: 24),
          _buildTimelineDate('5 December'),
          _buildTimelineItem(time: '03:52', category: 'Marketing', title: '2 Posts on Facebook', color: Colors.pinkAccent),
          _buildTimelineItem(time: '04:52', category: 'Design', title: 'Create Icon App', color: Colors.amber),
          _buildTimelineItem(time: '06:52', category: 'Programmer', title: 'Fixing Error Payment', color: Colors.lightBlue),
          _buildTimelineItem(time: '08:52', category: 'System Analyst', title: 'Create Form Interview', color: Colors.pinkAccent),
        ],
      ),
    );
  }

  Widget _buildTimelineDate(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(date, style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildTimelineItem({required String time, required String category, required String title, required Color color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(width: 16),
          Container(
            width: 2,
            height: 36,
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category, style: TextStyle(color: Colors.grey.shade500, fontSize: 10)),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(fontSize: 13)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
