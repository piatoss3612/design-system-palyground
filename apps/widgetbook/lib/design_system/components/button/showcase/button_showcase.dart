import 'package:flutter/material.dart';
import '../button.dart';
import '../button_types.dart';

class ButtonShowcase extends StatelessWidget {
  const ButtonShowcase({super.key});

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
                _buildMainTitle(context, 'Size'),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _buildSizeGroup(
                      context,
                      'Small',
                      ButtonSize.sm,
                    ),
                    _buildSizeGroup(
                      context,
                      'Medium',
                      ButtonSize.md,
                    ),
                  ],
                ),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'Label'),
                const SizedBox(height: 24),
                _buildLabelGroup(context),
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

  Widget _buildSizeGroup(
    BuildContext context,
    String title,
    ButtonSize size,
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
        Button(
          label: title,
          size: size,
        ),
      ],
    );
  }

  Widget _buildLabelGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Label',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Button(
              label: 'Button Text',
            ),
            Button(
              label: 'Another Button',
            ),
          ],
        ),
      ],
    );
  }
}

