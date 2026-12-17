
import 'package:flutter/material.dart';

void main() {
  runApp(const RePhoneApp());
}

const green = Color(0xFF159447);
const paleGreen = Color(0xFFEAF7EE);

class RePhoneApp extends StatelessWidget {
  const RePhoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RePhone',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  String search = '';

  final phones = [
    ['iPhone 11', '₹18,000', '4GB / 128GB', 'Good Condition'],
    ['Samsung S21', '₹16,500', '8GB / 128GB', 'Excellent'],
    ['Redmi Note 12', '₹8,000', '6GB / 128GB', 'Good Condition'],
    ['OnePlus 9', '₹14,000', '8GB / 128GB', 'Very Good'],
  ];

  void offer(String name, String price) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Make an Offer - $name'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Your offer price (₹)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('Demo: Offer submitted successfully!'),
                  ),
                );
              }
            },
            child: const Text('Submit Offer'),
          ),
        ],
      ),
    );
  }

  void sellPhone() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sell Your Old Phone'),
        content: const Text(
          'Phone listing form will include model, price, photos, '
          'RAM, storage, problems, bill, box and charger details.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = phones.where((p) =>
        p[0].toLowerCase().contains(search.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            const Icon(Icons.smartphone, color: green, size: 32),
            const SizedBox(width: 7),
            const Text(
              'RePhone',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: green,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Buy & Sell Used Phones',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find your perfect phone at the right price.',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    onPressed: sellPhone,
                    icon: const Icon(Icons.add),
                    label: const Text('SELL YOUR PHONE'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: InputDecoration(
                hintText: 'Search mobile phones...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: paleGreen,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Browse Categories',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 9,
              children: ['All Phones', 'iPhone', 'Samsung', 'Redmi', 'OnePlus']
                  .map((name) => ActionChip(
                        label: Text(name),
                        backgroundColor: paleGreen,
                        onPressed: () {
                          setState(() {
                            search = name == 'All Phones' ? '' : name;
                          });
                        },
                      ))
                  .toList(),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recently Added',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
                Text('${filtered.length} phones',
                    style: const TextStyle(color: green)),
              ],
            ),
            const SizedBox(height: 12),
            if (filtered.isEmpty)
              const Center(child: Text('No phones found'))
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.69,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final p = filtered[index];
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: paleGreen,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),
                            ),
                            child: const Icon(
                              Icons.smartphone,
                              size: 75,
                              color: green,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p[0],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              const SizedBox(height: 4),
                              Text(p[1],
                                  style: const TextStyle(
                                      color: green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18)),
                              Text(p[2],
                                  style: const TextStyle(fontSize: 12)),
                              Text(p[3],
                                  style: const TextStyle(
                                      fontSize: 11, color: Colors.grey)),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => offer(p[0], p[1]),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: green,
                                    foregroundColor: Colors.white,
                                  ),
                                  child: const Text('Make an Offer'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) {
          setState(() => selected = i);
          if (i == 1) sellPhone();
          if (i == 2) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('My Orders - Coming Soon')),
            );
          }
          if (i == 3) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile - Coming Soon')),
            );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Sell',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
