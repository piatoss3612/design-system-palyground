import 'package:flutter/material.dart';
import '../color.dart';
import 'color_utils.dart';

class ColorShowcase extends StatelessWidget {
  const ColorShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: constraints.maxWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          // Base Colors
          _buildMainTitle(context, 'Base Colors'),
          const SizedBox(height: 24),
          _buildColorGroup(
            context,
            'Blue',
            baseColors: [
              _ColorItem('blue300', DSColor.blue300),
              _ColorItem('blue400', DSColor.blue400),
              _ColorItem('blue500', DSColor.blue500),
              _ColorItem('blue600', DSColor.blue600),
              _ColorItem('blue700', DSColor.blue700),
              _ColorItem('blue800', DSColor.blue800),
            ],
            alphaColors: [
              _ColorItem('blue400_10', DSColor.blue400_10),
              _ColorItem('blue400_15', DSColor.blue400_15),
              _ColorItem('blue400_25', DSColor.blue400_25),
              _ColorItem('blue400_50', DSColor.blue400_50),
            ],
          ),
          const SizedBox(height: 32),
          _buildColorGroup(
            context,
            'Gray',
            baseColors: [
              _ColorItem('gray10', DSColor.gray10),
              _ColorItem('gray200', DSColor.gray200),
              _ColorItem('gray300', DSColor.gray300),
              _ColorItem('gray400', DSColor.gray400),
              _ColorItem('gray500', DSColor.gray500),
              _ColorItem('gray550', DSColor.gray550),
              _ColorItem('gray600', DSColor.gray600),
              _ColorItem('gray650', DSColor.gray650),
              _ColorItem('gray700', DSColor.gray700),
            ],
            alphaColors: [
              _ColorItem('gray10_7', DSColor.gray10_7),
              _ColorItem('gray10_10', DSColor.gray10_10),
              _ColorItem('gray10_15', DSColor.gray10_15),
              _ColorItem('gray10_50', DSColor.gray10_50),
              _ColorItem('gray700_50', DSColor.gray700_50),
              _ColorItem('gray700_60', DSColor.gray700_60),
              _ColorItem('gray700_80', DSColor.gray700_80),
            ],
          ),
          const SizedBox(height: 32),
          _buildColorGroup(
            context,
            'Orange',
            baseColors: [
              _ColorItem('orange400', DSColor.orange400),
              _ColorItem('orange500', DSColor.orange500),
            ],
            alphaColors: [
              _ColorItem('orange400_10', DSColor.orange400_10),
              _ColorItem('orange400_25', DSColor.orange400_25),
            ],
          ),
          const SizedBox(height: 48),
          // Semantic Colors
          _buildMainTitle(context, 'Semantic Colors'),
          const SizedBox(height: 24),
          // Background
          _buildGroupedSection(
            context,
            'Background',
            [
              _SubSection(
                'Surface',
                [
                  _ColorItem('background.surface.elevated', DSColor.background.surface.elevated),
                  _ColorItem('background.surface.surface', DSColor.background.surface.surface),
                  _ColorItem('background.surface.scrim', DSColor.background.surface.scrim),
                  _ColorItem('background.surface.ground', DSColor.background.surface.ground),
                ],
              ),
              _SubSection(
                'Fill',
                [
                  _ColorItem('background.fill.gray10', DSColor.background.fill.gray10),
                  _ColorItem('background.fill.gray10_50', DSColor.background.fill.gray10_50),
                  _ColorItem('background.fill.gray10_10', DSColor.background.fill.gray10_10),
                  _ColorItem('background.fill.gray10_7', DSColor.background.fill.gray10_7),
                  _ColorItem('background.fill.alert', DSColor.background.fill.alert),
                ],
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Stroke
          _buildGroupedSection(
            context,
            'Stroke',
            [
              _SubSection(
                'Separator',
                [
                  _ColorItem('stroke.separator.transparent', DSColor.stroke.separator.transparent),
                ],
              ),
              _SubSection(
                'Input',
                [
                  _ColorItem('stroke.input.base', DSColor.stroke.input.base),
                  _ColorItem('stroke.input.strong', DSColor.stroke.input.strong),
                ],
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Typography
          _buildSimpleSection(
            context,
            'Typography',
            [
              _ColorItem('typography.accent', DSColor.typography.accent),
              _ColorItem('typography.primary', DSColor.typography.primary),
              _ColorItem('typography.secondary', DSColor.typography.secondary),
              _ColorItem('typography.tertiary', DSColor.typography.tertiary),
              _ColorItem('typography.disabled', DSColor.typography.disabled),
              _ColorItem('typography.alert', DSColor.typography.alert),
            ],
          ),
          const SizedBox(height: 48),
          // Form
          _buildGroupedSection(
            context,
            'Form',
            [
              _SubSection(
                'Input',
                [
                  _ColorItem('form.input.placeholder', DSColor.form.input.placeholder),
                ],
              ),
            ],
          ),
          const SizedBox(height: 48),
          // Button
          _buildSimpleSection(
            context,
            'Button',
            [
              _ColorItem('button.primary', DSColor.button.primary),
              _ColorItem('button.primaryTransparent', DSColor.button.primaryTransparent),
              _ColorItem('button.secondary', DSColor.button.secondary),
              _ColorItem('button.disabled', DSColor.button.disabled),
              _ColorItem('button.primaryDisabled', DSColor.button.primaryDisabled),
            ],
          ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
    );
  }

  Widget _buildColorGroup(
    BuildContext context,
    String colorName, {
    required List<_ColorItem> baseColors,
    required List<_ColorItem> alphaColors,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          colorName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: baseColors.map((color) => _ColorSwatch(
            name: color.name,
            color: color.color,
          )).toList(),
        ),
        if (alphaColors.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(
            'Alpha Variants',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: alphaColors.map((color) => _ColorSwatch(
              name: color.name,
              color: color.color,
            )).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildGroupedSection(
    BuildContext context,
    String mainTitle,
    List<_SubSection> subSections,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainTitle,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 24),
        ...subSections.map((subSection) => Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subSection.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: subSection.colors.map((color) => _ColorSwatch(
                      name: color.name,
                      color: color.color,
                      isSemantic: true,
                    )).toList(),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildSimpleSection(
    BuildContext context,
    String title,
    List<_ColorItem> colors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((color) => _ColorSwatch(
            name: color.name,
            color: color.color,
            isSemantic: true,
          )).toList(),
        ),
      ],
    );
  }
}

class _ColorItem {
  final String name;
  final Color color;

  const _ColorItem(this.name, this.color);
}

class _SubSection {
  final String title;
  final List<_ColorItem> colors;

  const _SubSection(this.title, this.colors);
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;
  final bool isSemantic;

  const _ColorSwatch({
    required this.name,
    required this.color,
    this.isSemantic = false,
  });

  String _getFinalName(String fullName) {
    final parts = fullName.split('.');
    return parts.last;
  }

  String _colorToHex(Color color) {
    final value = color.value.toRadixString(16).toUpperCase();
    return '0x$value';
  }

  double? _getAlphaFromName(String name) {
    final parts = name.split('_');
    if (parts.length < 2) return null;
    
    final alphaPart = parts.last;
    final alphaValue = int.tryParse(alphaPart);
    if (alphaValue == null) return null;
    
    return alphaValue / 100.0;
  }

  String? _getBaseColorName(Color color) {
    // color_utils에서 제공하는 base color 리스트 사용
    for (final entry in getDSColorBaseColors().entries) {
      if (color.value == entry.value.value) {
        return entry.key;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final finalName = _getFinalName(name);
    final hexValue = _colorToHex(color);
    final alphaFromName = _getAlphaFromName(name);
    final isSemanticColor = isSemantic || name.contains('.');
    final baseColorName = isSemanticColor ? _getBaseColorName(color) : null;

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0x1A000000)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          finalName,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
        ),
        if (isSemanticColor && baseColorName != null) ...[
          const SizedBox(height: 2),
          Text(
            baseColorName,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
                  fontFamily: 'monospace',
                ),
            textAlign: TextAlign.center,
          ),
        ],
        if (!isSemanticColor) ...[
          const SizedBox(height: 4),
          Text(
            hexValue,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
                  fontFamily: 'monospace',
                ),
          ),
          if (alphaFromName != null) ...[
            const SizedBox(height: 2),
            Text(
              'Alpha: ${alphaFromName.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.5),
                    fontFamily: 'monospace',
                  ),
            ),
          ],
        ],
      ],
    );
  }
}

