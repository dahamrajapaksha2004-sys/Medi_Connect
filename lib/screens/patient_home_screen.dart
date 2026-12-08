import 'package:flutter/material.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  static const _teal = Color(0xFF08665B);
  static const _dark = Color(0xFF13343B);
  static const _muted = Color(0xFF425C61);
  static const _mint = Color(0xFFDFF1EC);
  static const _background = Color(0xFFF2F8F6);

  int _selectedTab = 0;
  String? _selectedService;

  void _openDiscover([String? service]) {
    setState(() {
      _selectedService = service;
      _selectedTab = 1;
    });
  }

  void _showInformation(String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const titles = ['MediConnect', 'Discover', 'Bookings', 'Profile'];

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _dark,
        title: Text(
          titles[_selectedTab],
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () => _showInformation(
              'Notifications',
              'Appointment updates will appear here.',
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              key: ValueKey(_selectedTab),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: switch (_selectedTab) {
                0 => _buildHome(),
                1 => [
                  _sectionTitle(_selectedService ?? 'Find healthcare'),
                  const SizedBox(height: 8),
                  const Text('Service listings will be available here.'),
                ],
                2 => [_appointmentCard()],
                _ => [
                  _sectionTitle('Patient profile'),
                  const SizedBox(height: 8),
                  const Text('Your patient details will appear here.'),
                ],
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: _mint,
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() {
            _selectedTab = index;
            if (index == 1) _selectedService = null;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  List<Widget> _buildHome() {
    return [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: _dark,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              backgroundColor: _mint,
              foregroundColor: _teal,
              child: Icon(Icons.medical_services_outlined),
            ),
            const SizedBox(height: 14),
            const Text(
              'Find the care you need',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Browse doctors, lab tests, and health check-ups.',
              style: TextStyle(color: _mint, height: 1.4),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => _openDiscover(),
              icon: const Icon(Icons.search),
              label: const Text('Find care'),
              style: FilledButton.styleFrom(
                backgroundColor: _mint,
                foregroundColor: _dark,
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      _sectionTitle('Browse by service'),
      const SizedBox(height: 10),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _serviceChip('Doctors', Icons.medical_services_outlined),
          _serviceChip('Lab tests', Icons.science_outlined),
          _serviceChip('Health packages', Icons.health_and_safety_outlined),
        ],
      ),
      const SizedBox(height: 24),
      _sectionTitle('Your appointments'),
      const SizedBox(height: 10),
      _appointmentCard(),
      const SizedBox(height: 12),
      Card(
        color: Colors.white,
        elevation: 0,
        child: ListTile(
          leading: const Icon(Icons.local_offer_outlined, color: _teal),
          title: const Text('Health offers'),
          subtitle: const Text('Check-ups and wellness packages'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showInformation(
            'Health offers',
            'Available offers will appear here.',
          ),
        ),
      ),
    ];
  }

  Widget _appointmentCard() {
    return Card(
      color: Colors.white,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.event_available_outlined, color: _teal),
              title: Text('No upcoming appointments'),
              subtitle: Text('Choose a healthcare service to get started.'),
            ),
            TextButton(
              onPressed: () => _openDiscover(),
              child: const Text('Browse services'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _dark,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _serviceChip(String label, IconData icon) {
    return ActionChip(
      backgroundColor: Colors.white,
      avatar: Icon(icon, size: 18, color: _teal),
      label: Text(label, style: const TextStyle(color: _muted)),
      onPressed: () => _openDiscover(label),
    );
  }
}