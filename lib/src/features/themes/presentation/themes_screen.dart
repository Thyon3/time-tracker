import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Themes screen for app customization
class ThemesScreen extends ConsumerStatefulWidget {
  const ThemesScreen({super.key});

  @override
  ConsumerState<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends ConsumerState<ThemesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedTheme = 'Light';
  String _selectedColorScheme = 'Blue';
  bool _customThemeEnabled = false;
  double _borderRadius = 8.0;
  double _fontSize = 14.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Themes'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Presets'),
            Tab(text: 'Custom'),
            Tab(text: 'Fonts'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPresetsTab(),
          _buildCustomTab(),
          _buildFontsTab(),
        ],
      ),
    );
  }

  Widget _buildPresetsTab() {
    final presetThemes = [
      PresetTheme(
        id: 'light',
        name: 'Light',
        description: 'Clean and bright interface',
        preview: Colors.white,
        isDefault: true,
      ),
      PresetTheme(
        id: 'dark',
        name: 'Dark',
        description: 'Easy on the eyes in low light',
        preview: Colors.grey[800]!,
      ),
      PresetTheme(
        id: 'blue',
        name: 'Ocean Blue',
        description: 'Calming blue tones',
        preview: Colors.blue[100]!,
      ),
      PresetTheme(
        id: 'green',
        name: 'Forest Green',
        description: 'Natural green shades',
        preview: Colors.green[100]!,
      ),
      PresetTheme(
        id: 'purple',
        name: 'Royal Purple',
        description: 'Elegant purple theme',
        preview: Colors.purple[100]!,
      ),
      PresetTheme(
        id: 'orange',
        name: 'Sunset Orange',
        description: 'Warm orange colors',
        preview: Colors.orange[100]!,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCurrentThemeCard(),
          const SizedBox(height: 24),
          ...presetThemes.map((theme) => _buildPresetThemeCard(theme)),
        ],
      ),
    );
  }

  Widget _buildCustomTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildColorSchemeSelector(),
          const SizedBox(height: 24),
          _buildCustomizationOptions(),
          const SizedBox(height: 24),
          _buildPreviewCard(),
          const SizedBox(height: 24),
          _buildSaveResetButtons(),
        ],
      ),
    );
  }

  Widget _buildFontsTab() {
    final fontFamilies = [
      'System Default',
      'Roboto',
      'Open Sans',
      'Lato',
      'Montserrat',
      'Poppins',
      'Nunito',
      'Raleway',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFontFamilySelector(fontFamilies),
          const SizedBox(height: 24),
          _buildFontSizeControls(),
          const SizedBox(height: 24),
          _buildFontPreview(),
          const SizedBox(height: 24),
          _buildTypographySettings(),
        ],
      ),
    );
  }

  Widget _buildCurrentThemeCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: _getThemePreview(_selectedTheme),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Theme',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    _selectedTheme,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _getThemeDescription(_selectedTheme),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Switch(
              value: _customThemeEnabled,
              onChanged: (value) {
                setState(() {
                  _customThemeEnabled = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPresetThemeCard(PresetTheme theme) {
    final isSelected = _selectedTheme == theme.id;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _selectTheme(theme.id),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: theme.preview,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? Colors.blue : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      theme.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      theme.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (theme.isDefault) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'DEFAULT',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.blue[800],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Radio<String>(
                value: theme.id,
                groupValue: _selectedTheme,
                onChanged: (value) => _selectTheme(value!),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorSchemeSelector() {
    final colorSchemes = [
      {'name': 'Blue', 'color': Colors.blue},
      {'name': 'Green', 'color': Colors.green},
      {'name': 'Purple', 'color': Colors.purple},
      {'name': 'Orange', 'color': Colors.orange},
      {'name': 'Red', 'color': Colors.red},
      {'name': 'Teal', 'color': Colors.teal},
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Color Scheme',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: colorSchemes.map((scheme) {
                final isSelected = _selectedColorScheme == scheme['name'];
                return GestureDetector(
                  onTap: () => _selectColorScheme(scheme['name'] as String),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: scheme['color'] as Color,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 24,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomizationOptions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customization Options',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _buildSliderOption(
              'Border Radius',
              _borderRadius,
              0.0,
              20.0,
              (value) => setState(() => _borderRadius = value),
            ),
            const SizedBox(height: 16),
            _buildSliderOption(
              'Font Size',
              _fontSize,
              12.0,
              20.0,
              (value) => setState(() => _fontSize = value),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Enable Animations'),
              subtitle: const Text('Use smooth transitions'),
              value: true,
              onChanged: (value) {
                // TODO: Implement animation toggle
              },
            ),
            SwitchListTile(
              title: const Text('High Contrast'),
              subtitle: const Text('Increase contrast for better visibility'),
              value: false,
              onChanged: (value) {
                // TODO: Implement high contrast toggle
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderOption(
    String title,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Text(value.toStringAsFixed(1)),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: ((max - min) / 1).round(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildPreviewCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(_borderRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sample Title',
                    style: TextStyle(
                      fontSize: _fontSize + 4,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This is how your text will appear with the current settings. You can adjust the font size and border radius to customize the appearance.',
                    style: TextStyle(fontSize: _fontSize),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(_borderRadius),
                      ),
                    ),
                    child: Text('Sample Button'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveResetButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _saveCustomTheme,
            icon: const Icon(Icons.save),
            label: const Text('Save Theme'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _resetToDefaults,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset'),
          ),
        ),
      ],
    );
  }

  Widget _buildFontFamilySelector(List<String> fontFamilies) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Font Family',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...fontFamilies.map((font) => RadioListTile<String>(
              title: Text(font),
              value: font,
              groupValue: 'System Default',
              onChanged: (value) {
                // TODO: Implement font family change
              },
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeControls() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Font Size Adjustments',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _buildSliderOption(
              'Base Font Size',
              _fontSize,
              12.0,
              20.0,
              (value) => setState(() => _fontSize = value),
            ),
            const SizedBox(height: 16),
            _buildSliderOption(
              'Heading Font Size',
              _fontSize + 6,
              16.0,
              28.0,
              (value) {
                // TODO: Implement heading font size change
              },
            ),
            const SizedBox(height: 16),
            _buildSliderOption(
              'Body Font Size',
              _fontSize - 2,
              10.0,
              18.0,
              (value) {
                // TODO: Implement body font size change
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFontPreview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Font Preview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'The quick brown fox jumps over the lazy dog',
              style: TextStyle(fontSize: _fontSize + 8, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
              style: TextStyle(fontSize: _fontSize + 4),
            ),
            const SizedBox(height: 8),
            Text(
              'abcdefghijklmnopqrstuvwxyz',
              style: TextStyle(fontSize: _fontSize),
            ),
            const SizedBox(height: 8),
            Text(
              '0123456789 !@#$%^&*()',
              style: TextStyle(fontSize: _fontSize),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypographySettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Typography Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('System Font'),
              subtitle: const Text('Use system default font'),
              value: true,
              onChanged: (value) {
                // TODO: Implement system font toggle
              },
            ),
            SwitchListTile(
              title: const Text('Font Weight Adjustment'),
              subtitle: const Text('Adjust font weights for better readability'),
              value: false,
              onChanged: (value) {
                // TODO: Implement font weight adjustment
              },
            ),
            SwitchListTile(
              title: const Text('Letter Spacing'),
              subtitle: const Text('Adjust spacing between letters'),
              value: false,
              onChanged: (value) {
                // TODO: Implement letter spacing adjustment
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getThemePreview(String themeId) {
    switch (themeId) {
      case 'light':
        return Colors.white;
      case 'dark':
        return Colors.grey[800]!;
      case 'blue':
        return Colors.blue[100]!;
      case 'green':
        return Colors.green[100]!;
      case 'purple':
        return Colors.purple[100]!;
      case 'orange':
        return Colors.orange[100]!;
      default:
        return Colors.white;
    }
  }

  String _getThemeDescription(String themeId) {
    switch (themeId) {
      case 'light':
        return 'Clean and bright interface';
      case 'dark':
        return 'Easy on the eyes in low light';
      case 'blue':
        return 'Calming blue tones';
      case 'green':
        return 'Natural green shades';
      case 'purple':
        return 'Elegant purple theme';
      case 'orange':
        return 'Warm orange colors';
      default:
        return 'Default theme';
    }
  }

  void _selectTheme(String themeId) {
    setState(() {
      _selectedTheme = themeId;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Theme changed to $themeId')),
    );
  }

  void _selectColorScheme(String colorScheme) {
    setState(() {
      _selectedColorScheme = colorScheme;
    });
  }

  void _saveCustomTheme() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Custom theme saved')),
    );
  }

  void _resetToDefaults() {
    setState(() {
      _borderRadius = 8.0;
      _fontSize = 14.0;
      _selectedColorScheme = 'Blue';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings reset to defaults')),
    );
  }
}

/// Preset theme data class
class PresetTheme {
  const PresetTheme({
    required this.id,
    required this.name,
    required this.description,
    required this.preview,
    this.isDefault = false,
  });

  final String id;
  final String name;
  final String description;
  final Color preview;
  final bool isDefault;
}
