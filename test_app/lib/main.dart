import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TabListView());
  }
}

class TabListView extends StatelessWidget {
  const TabListView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(title: const Text('TabBarView в ListView')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('List Item 1', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 8),

            /// TabBar
            const TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'Tab 1'),
                Tab(text: 'Tab 2'),
                Tab(text: 'Tab 3'),
              ],
            ),

            /// TabBarView с контейнерами разных цветов
            SizedBox(
              height: 200,
              child: const TabBarView(
                children: [
                  ColoredTab(color: Colors.red, text: 'Контент 1'),
                  ColoredTab(color: Colors.green, text: 'Контент 2'),
                  ColoredTab(color: Colors.blue, text: 'Контент 3'),
                ],
              ),
            ),

            const SizedBox(height: 8),
            ...List.generate(
              20,
              (i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text('List Item ${i + 2}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ColoredTab extends StatelessWidget {
  final Color color;
  final String text;

  const ColoredTab({super.key, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color.withValues(alpha: 0.4),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}






//2 задача

// List<(int, int, int)> threeSum(List<int> nums) {
//   nums.sort();
//   final result = <(int, int, int)>[];

//   for (int i = 0; i < nums.length - 2; i++) {
//     if (i > 0 && nums[i] == nums[i - 1]) continue; // пропускаем дубликаты

//     int left = i + 1;
//     int right = nums.length - 1;

//     while (left < right) {
//       int sum = nums[i] + nums[left] + nums[right];
//       if (sum == 0) {
//         result.add((nums[i], nums[left], nums[right])); // Record
//         while (left < right && nums[left] == nums[left + 1]) left++;
//         while (left < right && nums[right] == nums[right - 1]) right--;
//         left++;
//         right--;
//       } else if (sum < 0) {
//         left++;
//       } else {
//         right--;
//       }
//     }
//   }

//   return result;
// }

// void main() {
//   print(threeSum([-1, 0, 1, 2, -1, -4]));
//   // Ожидаемый вывод: [(-1, -1, 2), (-1, 0, 1)]
// }
