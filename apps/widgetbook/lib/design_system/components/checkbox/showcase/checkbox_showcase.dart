import 'package:flutter/material.dart';
import 'package:design_system_playground/design_system_playground.dart';

class CheckboxShowcase extends StatefulWidget {
  const CheckboxShowcase({super.key});

  @override
  State<CheckboxShowcase> createState() => _CheckboxShowcaseState();
}

class _CheckboxShowcaseState extends State<CheckboxShowcase> {
  bool _isCheckedInteractive = false;
  bool _isCheckedWithLabel = false;
  final bool _isCheckedDisabled = true;
  final bool _isUncheckedDisabled = false;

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
                _buildMainTitle(context, 'Interactive States'),
                const SizedBox(height: 24),
                _buildInteractiveGroup(context),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'Disabled States'),
                const SizedBox(height: 24),
                _buildDisabledGroup(context),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'With Label'),
                const SizedBox(height: 24),
                _buildWithLabelGroup(context),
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

  Widget _buildInteractiveGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Interactive checkbox',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            DspCheckbox(
              value: _isCheckedInteractive,
              onChanged: (value) {
                setState(() {
                  _isCheckedInteractive = value;
                });
              },
            ),
            const SizedBox(width: 12),
            Text(
              _isCheckedInteractive ? 'Checked' : 'Unchecked',
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDisabledGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Disabled states',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 24,
          runSpacing: 16,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Disabled (unchecked)',
                  style: TextStyle(fontSize: 12, color: Color(0xFF868E96)),
                ),
                const SizedBox(height: 8),
                DspCheckbox(
                  value: _isUncheckedDisabled,
                  onChanged: null,
                  disabled: true,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Disabled (checked)',
                  style: TextStyle(fontSize: 12, color: Color(0xFF868E96)),
                ),
                const SizedBox(height: 8),
                DspCheckbox(
                  value: _isCheckedDisabled,
                  onChanged: null,
                  disabled: true,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWithLabelGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Checkbox with label text',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        _CheckboxWithLabel(
          label: 'I understand and wish to proceed.',
          value: _isCheckedWithLabel,
          onChanged: (value) {
            setState(() {
              _isCheckedWithLabel = value;
            });
          },
        ),
      ],
    );
  }
}

class _CheckboxWithLabel extends StatelessWidget {
  const _CheckboxWithLabel({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DspCheckbox(
            value: value,
            onChanged: onChanged,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontFamily: DspTokens.fontFamilyInter,
              fontSize: 13,
              fontWeight: DspTokens.fontWeightRegular,
              color: Color(0xFF212529),
            ),
          ),
        ],
      ),
    );
  }
}
