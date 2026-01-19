import 'package:flutter/material.dart';
import 'package:design_system_playground/design_system_playground.dart';

class GuideBoxShowcase extends StatelessWidget {
  const GuideBoxShowcase({super.key});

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
                _buildMainTitle(context, 'Default'),
                const SizedBox(height: 24),
                _buildDefaultGroup(context),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'With Icon'),
                const SizedBox(height: 24),
                _buildWithIconGroup(context),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'Message Variations'),
                const SizedBox(height: 24),
                _buildMessageVariationsGroup(context),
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

  Widget _buildDefaultGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Standard warning message',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        const SizedBox(
          width: 336,
          child: DspGuideBox(
            message:
                'Some assets like inscriptions, BRC20, Runes, or NFTs may not be filtered properly right now.',
          ),
        ),
      ],
    );
  }

  Widget _buildWithIconGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'With warning icon',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 336,
          child: DspGuideBox(
            message:
                'Some assets like inscriptions, BRC20, Runes, or NFTs may not be filtered properly right now.',
            icon: Icon(
              Icons.warning_amber_rounded,
              color: DspTokens.colorYellow400,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageVariationsGroup(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Different message lengths',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            const SizedBox(
              width: 336,
              child: DspGuideBox(
                message: 'Short warning message.',
              ),
            ),
            const SizedBox(
              width: 336,
              child: DspGuideBox(
                message:
                    'This is a medium-length warning message that provides more context to the user.',
              ),
            ),
            const SizedBox(
              width: 336,
              child: DspGuideBox(
                message:
                    'This is a longer warning message that demonstrates how the component handles multiple lines of text. It wraps properly and maintains proper spacing throughout the content area.',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
