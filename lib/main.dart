import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AssignmentApp());

class AssignmentApp extends StatefulWidget {
  const AssignmentApp({super.key});
  @override
  State<AssignmentApp> createState() => _AssignmentAppState();
}

class _AssignmentAppState extends State<AssignmentApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme(bool isDark) {
    setState(() => _themeMode = isDark ? ThemeMode.light : ThemeMode.dark);
  }

  ThemeData _buildTheme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF3657D5),
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'DejaVuSans',
      textTheme: ThemeData(brightness: brightness).textTheme.apply(
        fontFamily: 'DejaVuSans',
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Assignment 2',
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: MainNavigation(onToggleTheme: _toggleTheme),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.onToggleTheme});
  final ValueChanged<bool> onToggleTheme;
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screens = [
      ProfileScreen(isDark: isDark, onToggleTheme: widget.onToggleTheme),
      CatalogScreen(isDark: isDark, onToggleTheme: widget.onToggleTheme),
      RegistrationScreen(isDark: isDark, onToggleTheme: widget.onToggleTheme),
    ];
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Catalog'),
          NavigationDestination(icon: Icon(Icons.app_registration), selectedIcon: Icon(Icons.assignment_turned_in), label: 'Register'),
        ],
      ),
    );
  }
}

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key, required this.isDark, required this.onChanged});
  final bool isDark;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
    onPressed: () => onChanged(isDark),
    icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.isDark, required this.onToggleTheme});
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('My Profile', style: theme.textTheme.titleLarge), actions: [ThemeToggle(isDark: isDark, onChanged: onToggleTheme)]),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  Stack(clipBehavior: Clip.none, children: [
                    CircleAvatar(radius: 62, backgroundColor: scheme.secondaryContainer, backgroundImage: const AssetImage('assets/images/profile.webp')),
                    Positioned(bottom: 2, right: -3, child: CircleAvatar(radius: 15, backgroundColor: scheme.primary, child: Icon(Icons.check, color: scheme.onPrimary, size: 18))),
                  ]),
                  const SizedBox(height: 18),
                  Text('Ahmed Student', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Computer Science Student', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 22),
                  const Divider(),
                  const SizedBox(height: 8),
                  const ContactRow(icon: Icons.email_outlined, title: 'Email', value: 'ahmed@student.com'),
                  const ContactRow(icon: Icons.phone_outlined, title: 'Phone', value: '+966 500 000 000'),
                  const ContactRow(icon: Icons.location_on_outlined, title: 'Location', value: 'Saudi Arabia'),
                  const ContactRow(icon: Icons.school_outlined, title: 'Education', value: 'University Student'),
                  const SizedBox(height: 18),
                  SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.mail), label: const Text('Contact Me'))),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Text('Welcome to my profile!', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          ]),
        ),
      ),
    );
  }
}

class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.icon, required this.title, required this.value});
  final IconData icon;
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(children: [
        Icon(icon, color: theme.colorScheme.primary, size: 24),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold)),
          Text(value, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ])),
      ]),
    );
  }
}

class CatalogItem {
  const CatalogItem({required this.title, required this.subtitle, required this.price, required this.icon});
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;
}

const List<CatalogItem> sampleItems = [
  CatalogItem(title: 'Espresso', subtitle: 'Strong and small', price: 8, icon: Icons.coffee),
  CatalogItem(title: 'Latte', subtitle: 'Milky coffee', price: 12, icon: Icons.local_cafe),
  CatalogItem(title: 'Karak Tea', subtitle: 'Spiced milk tea', price: 5, icon: Icons.emoji_food_beverage),
  CatalogItem(title: 'Chicken Sandwich', subtitle: 'Grilled with salad', price: 18, icon: Icons.lunch_dining),
  CatalogItem(title: 'Croissant', subtitle: 'Fresh and buttery', price: 9, icon: Icons.bakery_dining),
  CatalogItem(title: 'Chocolate Cake', subtitle: 'One slice', price: 14, icon: Icons.cake),
  CatalogItem(title: 'Ice Cream', subtitle: 'Two scoops', price: 10, icon: Icons.icecream),
  CatalogItem(title: 'Noodle Bowl', subtitle: 'Hot and spicy', price: 22, icon: Icons.ramen_dining),
  CatalogItem(title: 'Pizza Slice', subtitle: 'Margherita', price: 11, icon: Icons.local_pizza),
  CatalogItem(title: 'Fish Plate', subtitle: 'Served with rice', price: 28, icon: Icons.set_meal),
];

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.isDark, required this.onToggleTheme});
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool showGrid = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Food Catalog', style: theme.textTheme.titleLarge), actions: [
        IconButton(onPressed: () => setState(() => showGrid = !showGrid), icon: Icon(showGrid ? Icons.list : Icons.grid_view), tooltip: 'Change View'),
        ThemeToggle(isDark: widget.isDark, onChanged: widget.onToggleTheme),
      ]),
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: Row(children: [
          Expanded(child: Text('Our Menu', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
          SegmentedButton<bool>(segments: const [ButtonSegment(value: false, icon: Icon(Icons.list)), ButtonSegment(value: true, icon: Icon(Icons.grid_view))], selected: {showGrid}, onSelectionChanged: (selection) => setState(() => showGrid = selection.first)),
        ])),
        Expanded(child: showGrid ? _buildGridView(context) : _buildListView(context)),
      ])),
    );
  }

  Widget _buildListView(BuildContext context) => ListView.builder(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    itemCount: sampleItems.length,
    itemBuilder: (context, index) {
      final item = sampleItems[index];
      final scheme = Theme.of(context).colorScheme;
      return Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
        leading: CircleAvatar(backgroundColor: scheme.secondaryContainer, child: Icon(item.icon, color: scheme.onSecondaryContainer)),
        title: Text(item.title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(item.subtitle),
        trailing: Text('${item.price.toStringAsFixed(2)} SAR', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary, fontWeight: FontWeight.bold)),
      ));
    },
  );

  Widget _buildGridView(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    return GridView.count(
      crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
      padding: const EdgeInsets.all(16), childAspectRatio: 0.95,
      children: sampleItems.map((item) => Card(child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(item.icon, size: 42, color: scheme.primary),
          const SizedBox(height: 12),
          Text(item.title, textAlign: TextAlign.center, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(item.subtitle, textAlign: TextAlign.center, style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          Text('${item.price.toStringAsFixed(2)} SAR', style: theme.textTheme.labelLarge?.copyWith(color: scheme.primary, fontWeight: FontWeight.bold)),
        ]),
      ))).toList(),
    );
  }
}

class Registration {
  const Registration({required this.name, required this.email, required this.age, required this.country, required this.rating});
  final String name, email, age, country;
  final double rating;
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.isDark, required this.onToggleTheme});
  final bool isDark;
  final ValueChanged<bool> onToggleTheme;
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();
  String? _country;
  bool _obscurePassword = true;
  bool _acceptedTerms = false;
  bool _submittedOnce = false;
  double _rating = 3;
  final List<Registration> _registrations = [];

  @override
  void dispose() {
    _nameController.dispose(); _emailController.dispose();
    _passwordController.dispose(); _ageController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear(); _emailController.clear();
    _passwordController.clear(); _ageController.clear();
    setState(() { _country = null; _acceptedTerms = false; _rating = 3; _obscurePassword = true; _submittedOnce = false; });
  }

  void _submit() {
    setState(() => _submittedOnce = true);
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final registration = Registration(
      name: _nameController.text.trim(), email: _emailController.text.trim(),
      age: _ageController.text.trim(), country: _country!, rating: _rating,
    );
    setState(() => _registrations.insert(0, registration));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration submitted successfully.')));
    showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Registration Summary'),
      content: Text('Name: ${registration.name}\nEmail: ${registration.email}\nAge / Phone: ${registration.age}\nCountry: ${registration.country}\nSatisfaction: ${registration.rating.toStringAsFixed(0)} / 5'),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Close'))],
    ));
    _resetForm();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('Registration Form', style: theme.textTheme.titleLarge), actions: [ThemeToggle(isDark: widget.isDark, onChanged: widget.onToggleTheme)]),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
        Text('Create your account', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text('Please complete all required fields.', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: 18),
        Form(
          key: _formKey,
          autovalidateMode: _submittedOnce ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextFormField(controller: _nameController, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person_outline)), validator: (value) { final text = value?.trim() ?? ''; if (text.isEmpty) return 'Full name is required.'; if (text.length < 3) return 'Name must be at least 3 characters.'; return null; }, onSaved: (_) {}),
            const SizedBox(height: 14),
            TextFormField(controller: _emailController, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), validator: (value) { final email = value?.trim() ?? ''; if (email.isEmpty) return 'Email is required.'; if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(email)) return 'Enter a valid email address.'; return null; }, onSaved: (_) {}),
            const SizedBox(height: 14),
            TextFormField(controller: _passwordController, obscureText: _obscurePassword, decoration: InputDecoration(labelText: 'Password', prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(tooltip: _obscurePassword ? 'Show password' : 'Hide password', onPressed: () => setState(() => _obscurePassword = !_obscurePassword), icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined))), validator: (value) { final password = value ?? ''; if (password.isEmpty) return 'Password is required.'; if (password.length < 8) return 'Password must be at least 8 characters.'; return null; }, onSaved: (_) {}),
            const SizedBox(height: 14),
            TextFormField(controller: _ageController, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly], decoration: const InputDecoration(labelText: 'Age or phone number', prefixIcon: Icon(Icons.numbers)), validator: (value) { if (value == null || value.trim().isEmpty) return 'This field is required.'; return null; }, onSaved: (_) {}),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(value: _country, decoration: const InputDecoration(labelText: 'Country', prefixIcon: Icon(Icons.public)), items: const [DropdownMenuItem(value: 'Saudi Arabia', child: Text('Saudi Arabia')), DropdownMenuItem(value: 'United Arab Emirates', child: Text('United Arab Emirates')), DropdownMenuItem(value: 'Kuwait', child: Text('Kuwait')), DropdownMenuItem(value: 'Qatar', child: Text('Qatar')), DropdownMenuItem(value: 'Bahrain', child: Text('Bahrain')), DropdownMenuItem(value: 'Oman', child: Text('Oman'))], onChanged: (value) => setState(() => _country = value), validator: (value) => value == null ? 'Please select your country.' : null),
            const SizedBox(height: 8),
            FormField<bool>(initialValue: _acceptedTerms, validator: (value) => value == true ? null : 'You must accept the terms.' , builder: (field) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CheckboxListTile(contentPadding: EdgeInsets.zero, controlAffinity: ListTileControlAffinity.leading, value: _acceptedTerms, title: const Text('I agree to the terms and conditions'), onChanged: (value) { setState(() => _acceptedTerms = value ?? false); field.didChange(_acceptedTerms); }),
              if (field.errorText != null) Padding(padding: const EdgeInsets.only(left: 12), child: Text(field.errorText!, style: theme.textTheme.bodySmall?.copyWith(color: scheme.error))),
            ])),
            const SizedBox(height: 8),
            Text('Satisfaction level: ${_rating.toStringAsFixed(0)} / 5', style: theme.textTheme.titleSmall),
            Slider(value: _rating, min: 1, max: 5, divisions: 4, label: _rating.toStringAsFixed(0), onChanged: (value) => setState(() => _rating = value)),
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: _submit, icon: const Icon(Icons.check_circle_outline), label: const Text('Submit')),
            const SizedBox(height: 8),
            OutlinedButton.icon(onPressed: _resetForm, icon: const Icon(Icons.refresh), label: const Text('Reset')),
          ]),
        ),
        if (_registrations.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text('Submitted registrations', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ..._registrations.map((registration) => Dismissible(
            key: ValueKey('${registration.email}-${registration.name}'),
            direction: DismissDirection.endToStart,
            background: Container(alignment: Alignment.centerRight, padding: const EdgeInsets.symmetric(horizontal: 20), decoration: BoxDecoration(color: scheme.errorContainer, borderRadius: BorderRadius.circular(16)), child: Icon(Icons.delete_outline, color: scheme.onErrorContainer)),
            onDismissed: (_) => setState(() => _registrations.remove(registration)),
            child: Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: Text(registration.name), subtitle: Text('${registration.email} • ${registration.country}'), trailing: const Icon(Icons.swipe_left))),
          )),
          Text('Swipe a registration left to delete it.', style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ])),
    );
  }
}
