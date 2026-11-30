import 'package:flutter/material.dart';

void main() => runApp(const WorkFlowApp());

class WorkFlowApp extends StatelessWidget {
  const WorkFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF6759E8);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WorkFlow AI',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF7F7FB),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class Task {
  Task(this.title, this.project, this.due, {this.done = false, this.priority = 'Medium'});
  String title;
  String project;
  String due;
  bool done;
  String priority;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final List<Task> tasks = [
    Task('Review security research paper', 'University', 'Today', priority: 'High'),
    Task('Prepare project proposal', 'WorkFlow AI', 'Today'),
    Task('Reply to project team', 'WorkFlow AI', 'Tomorrow', done: true),
    Task('Update portfolio website', 'Career', 'Fri'),
  ];

  int get completed => tasks.where((t) => t.done).length;
  int get pending => tasks.length - completed;

  void addTask() {
    final controller = TextEditingController();
    String priority = 'Medium';
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setDialog) => AlertDialog(
        title: const Text('Create a task'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'What needs to be done?')),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: priority,
            decoration: const InputDecoration(labelText: 'Priority'),
            items: ['Low', 'Medium', 'High'].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
            onChanged: (v) => setDialog(() => priority = v ?? 'Medium'),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () {
            if (controller.text.trim().isNotEmpty) {
              setState(() => tasks.insert(0, Task(controller.text.trim(), 'Personal', 'Today', priority: priority)));
              Navigator.pop(context);
            }
          }, child: const Text('Add task')),
        ],
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      dashboard(),
      taskPage(),
      projectsPage(),
      analyticsPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7FB),
        title: Row(children: [
          Container(width: 34, height: 34, decoration: BoxDecoration(color: const Color(0xFF6759E8), borderRadius: BorderRadius.circular(11)),
            child: const Icon(Icons.bolt_rounded, color: Colors.white)),
          const SizedBox(width: 10),
          const Text('WorkFlow AI', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -.4)),
        ]),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          const Padding(padding: EdgeInsets.only(right: 16), child: CircleAvatar(radius: 17, backgroundColor: Color(0xFFE6E2FF), child: Text('A', style: TextStyle(color: Color(0xFF5144C8), fontWeight: FontWeight.bold)))),
        ],
      ),
      body: SafeArea(child: pages[tab]),
      floatingActionButton: tab == 1 || tab == 0 ? FloatingActionButton(
        onPressed: addTask, backgroundColor: const Color(0xFF6759E8),
        child: const Icon(Icons.add, color: Colors.white),
      ) : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline_rounded), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.folder_open_rounded), label: 'Projects'),
          NavigationDestination(icon: Icon(Icons.insights_rounded), label: 'Insights'),
        ],
      ),
    );
  }

  Widget dashboard() {
    final todayTasks = tasks.where((t) => t.due == 'Today').toList();
    return ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 100), children: [
      const Text('Tuesday, your workspace', style: TextStyle(color: Colors.black54, fontSize: 13)),
      const SizedBox(height: 5),
      const Text('Good to see you 👋', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: -.8)),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF6759E8), Color(0xFF9185F5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [Icon(Icons.auto_awesome, color: Colors.white, size: 18), SizedBox(width: 7), Text('AI DAILY BRIEFING', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1))]),
          const SizedBox(height: 13),
          const Text('Make today count.', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('You have $pending tasks waiting. Focus on your high-priority work first.', style: const TextStyle(color: Colors.white, height: 1.4)),
          const SizedBox(height: 15),
          OutlinedButton.icon(
            onPressed: () => setState(() => tab = 1),
            icon: const Icon(Icons.arrow_forward, size: 16),
            label: const Text('View my tasks'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70)),
          )
        ]),
      ),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(child: statCard('Tasks left', '$pending', Icons.pending_actions_rounded, const Color(0xFFFFA94D))),
        const SizedBox(width: 12),
        Expanded(child: statCard('Completed', '$completed', Icons.task_alt_rounded, const Color(0xFF42B883))),
      ]),
      const SizedBox(height: 24),
      sectionHeader('Today’s priorities', 'See all', () => setState(() => tab = 1)),
      const SizedBox(height: 10),
      if (todayTasks.isEmpty) emptyState('You’re all caught up!'),
      ...todayTasks.take(4).map(taskTile),
      const SizedBox(height: 18),
      sectionHeader('Your projects', 'Explore', () => setState(() => tab = 2)),
      const SizedBox(height: 10),
      projectCard('WorkFlow AI', 'Product development', 0.65, const Color(0xFF6759E8), Icons.auto_awesome),
      projectCard('Cybersecurity MSc', 'Research & assignments', 0.42, const Color(0xFF24A6A1), Icons.shield_outlined),
    ]);
  }

  Widget taskPage() => ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 100), children: [
    const Text('Your tasks', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const SizedBox(height: 5),
    Text('$pending remaining · $completed completed', style: const TextStyle(color: Colors.black54)),
    const SizedBox(height: 18),
    ...tasks.map(taskTile),
    if (tasks.isEmpty) emptyState('Add your first task to get started.'),
  ]);

  Widget projectsPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Projects', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6),
    const Text('Keep your work organised in one place.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 18),
    projectCard('WorkFlow AI', 'Product development', 0.65, const Color(0xFF6759E8), Icons.auto_awesome),
    projectCard('Cybersecurity MSc', 'Research & assignments', 0.42, const Color(0xFF24A6A1), Icons.shield_outlined),
    projectCard('Career development', 'Applications & portfolio', 0.28, const Color(0xFFE69A3A), Icons.rocket_launch_outlined),
  ]);

  Widget analyticsPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Productivity insights', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6),
    const Text('A snapshot of your progress.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 20),
    statCard('Tasks completed', '$completed', Icons.task_alt_rounded, const Color(0xFF42B883)),
    const SizedBox(height: 12),
    statCard('Tasks remaining', '$pending', Icons.pending_actions_rounded, const Color(0xFFFFA94D)),
    const SizedBox(height: 20),
    Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Completion rate', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 14),
      LinearProgressIndicator(value: tasks.isEmpty ? 0 : completed / tasks.length, minHeight: 10, borderRadius: BorderRadius.circular(10), color: const Color(0xFF6759E8), backgroundColor: const Color(0xFFEAE8F8)),
      const SizedBox(height: 9),
      Text('${tasks.isEmpty ? 0 : (completed / tasks.length * 100).round()}% of your sample tasks completed', style: const TextStyle(color: Colors.black54)),
    ]))),
    const SizedBox(height: 16),
    const Card(child: Padding(padding: EdgeInsets.all(18), child: Row(children: [
      Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF6759E8), size: 28),
      SizedBox(width: 12),
      Expanded(child: Text('Tip: Break large tasks into smaller actions to make progress easier to track.', style: TextStyle(height: 1.4))),
    ]))),
  ]);

  Widget statCard(String title, String value, IconData icon, Color color) => Card(
    child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(.13), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: color)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ])),
    ])),
  );

  Widget sectionHeader(String title, String action, VoidCallback onTap) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
    TextButton(onPressed: onTap, child: Text(action)),
  ]);

  Widget taskTile(Task task) => Card(
    margin: const EdgeInsets.only(bottom: 9),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      leading: Checkbox(
        value: task.done,
        activeColor: const Color(0xFF6759E8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        onChanged: (v) => setState(() => task.done = v ?? false),
      ),
      title: Text(task.title, style: TextStyle(fontWeight: FontWeight.w600, decoration: task.done ? TextDecoration.lineThrough : null, color: task.done ? Colors.black45 : Colors.black87)),
      subtitle: Text('${task.project}  ·  ${task.due}', style: const TextStyle(fontSize: 12)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(color: task.priority == 'High' ? const Color(0xFFFFE9E7) : const Color(0xFFF0EEFF), borderRadius: BorderRadius.circular(8)),
        child: Text(task.priority, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: task.priority == 'High' ? const Color(0xFFD65A4A) : const Color(0xFF6759E8))),
      ),
    ),
  );

  Widget projectCard(String title, String subtitle, double progress, Color color, IconData icon) => Card(
    margin: const EdgeInsets.only(bottom: 11),
    child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      Row(children: [
        Container(width: 43, height: 43, decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: color)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ])),
        Text('${(progress * 100).round()}%', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
      ]),
      const SizedBox(height: 14),
      LinearProgressIndicator(value: progress, minHeight: 7, borderRadius: BorderRadius.circular(8), color: color, backgroundColor: color.withOpacity(.12)),
    ])),
  );

  Widget emptyState(String message) => Padding(padding: const EdgeInsets.all(24), child: Center(child: Text(message, style: const TextStyle(color: Colors.black54))));
}
