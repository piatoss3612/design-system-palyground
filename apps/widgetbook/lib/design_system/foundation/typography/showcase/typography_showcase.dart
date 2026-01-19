import 'package:flutter/material.dart';
import '../typography.dart';
import '../../color/color.dart';

class TypographyShowcase extends StatelessWidget {
  const TypographyShowcase({super.key});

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
                _buildMainTitle(context, 'Display Styles'),
                const SizedBox(height: 24),
                _buildTypographyComparison(
                    context, 'Display XL', DSTypography.displayXl),
                _buildTypographyComparison(
                    context, 'Display LG', DSTypography.displayLg),
                _buildTypographyComparison(
                    context, 'Display MD', DSTypography.displayMd),
                _buildTypographyComparison(
                    context, 'Display SM', DSTypography.displaySm),
                _buildTypographyComparison(
                    context, 'Display XS', DSTypography.displayXs),
                _buildTypographyComparison(
                    context, 'Display XXS', DSTypography.displayXxs),
                const SizedBox(height: 48),
                _buildMainTitle(context, 'Text Styles'),
                const SizedBox(height: 24),
                _buildTypographyComparison(
                    context, 'Text XL', DSTypography.textXl),
                _buildTypographyComparison(
                    context, 'Text LG', DSTypography.textLg),
                _buildTypographyComparison(
                    context, 'Text MD', DSTypography.textMd),
                _buildTypographyComparison(
                    context, 'Text SM', DSTypography.textSm),
                _buildTypographyComparison(
                    context, 'Text XS', DSTypography.textXs),
                _buildTypographyComparison(
                    context, 'Text XXS', DSTypography.textXxs),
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
      style: DSTypography.displaySm.semibold(DSColor.gray700),
    );
  }

  Widget _buildTypographyComparison(
    BuildContext context,
    String title,
    TypographyStyle style,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: DSColor.gray200),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: DSColor.gray10,
                borderRadius: BorderRadius.vertical(top: Radius.circular(7)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: DSTypography.textMd.semibold(DSColor.gray700),
                  ),
                  Text(
                    '${style.fontSize}px / ${style.lineHeight} / ${style.letterSpacing.toStringAsFixed(2)}px',
                    style: DSTypography.textXs.regular(DSColor.gray500),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: DSColor.gray200)),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      'Weight',
                      style: DSTypography.textXs.semibold(DSColor.gray500),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Inter',
                      style: DSTypography.textXs.semibold(DSColor.gray500),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'NotoSansKR',
                      style: DSTypography.textXs.semibold(DSColor.gray500),
                    ),
                  ),
                ],
              ),
            ),
            _buildWeightComparisonRow(context, 'Semibold', style.semibold),
            _buildWeightComparisonRow(context, 'Medium', style.medium),
            _buildWeightComparisonRow(context, 'Regular', style.regular),
          ],
        ),
      ),
    );
  }

  Widget _buildWeightComparisonRow(
    BuildContext context,
    String weightName,
    TextStyle Function(Color?, {String? fontFamily}) styleBuilder,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: DSColor.gray200)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              weightName,
              style: DSTypography.textXs.regular(DSColor.gray500),
            ),
          ),
          Expanded(
            child: Text(
              'The quick brown fox',
              style:
                  styleBuilder(DSColor.gray700, fontFamily: DSFontFamily.inter),
            ),
          ),
          Expanded(
            child: Text(
              '다람쥐 헌 쳇바퀴에 타고파',
              style: styleBuilder(DSColor.gray700,
                  fontFamily: DSFontFamily.notoSansKR),
            ),
          ),
        ],
      ),
    );
  }
}
