import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../widgets/chat_list_tile.dart';
import 'chat_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {},
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'new_group', child: Text('New group')),
              const PopupMenuItem(
                  value: 'new_broadcast', child: Text('New broadcast')),
              const PopupMenuItem(
                  value: 'linked_devices', child: Text('Linked devices')),
              const PopupMenuItem(
                  value: 'starred_messages',
                  child: Text('Starred messages')),
              const PopupMenuItem(
                  value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          tabs: const [
            Tab(icon: Icon(Icons.camera_alt_outlined, size: 20)),
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const _CameraTab(),
          _ChatsTab(),
          const _StatusTab(),
          const _CallsTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF25D366),
        child: const Icon(Icons.chat_outlined, color: Colors.white),
      ),
    );
  }
}

class _ChatsTab extends StatelessWidget {
  final contacts = DummyData.contacts;

  _ChatsTab();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: contacts.length,
      separatorBuilder: (context, index) => const Divider(
        height: 1,
        indent: 80,
        endIndent: 0,
        color: Color(0xFFEEEEEE),
      ),
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ChatListTile(
          contact: contact,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatPage(contact: contact),
              ),
            );
          },
        );
      },
    );
  }
}

class _CameraTab extends StatelessWidget {
  const _CameraTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.camera_alt_outlined,
              size: 72, color: Color(0xFF25D366)),
          SizedBox(height: 16),
          Text(
            'Camera',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF8C8C8C),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusTab extends StatelessWidget {
  const _StatusTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.circle_outlined, size: 72, color: Color(0xFF25D366)),
          SizedBox(height: 16),
          Text(
            'Status',
            style: TextStyle(fontSize: 18, color: Color(0xFF8C8C8C)),
          ),
        ],
      ),
    );
  }
}

class _CallsTab extends StatelessWidget {
  const _CallsTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.phone_outlined, size: 72, color: Color(0xFF25D366)),
          SizedBox(height: 16),
          Text(
            'Calls',
            style: TextStyle(fontSize: 18, color: Color(0xFF8C8C8C)),
          ),
        ],
      ),
    );
  }
}