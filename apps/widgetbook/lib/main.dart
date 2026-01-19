import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:design_system_playground/design_system_playground.dart';
import 'design_system/foundation/color/showcase/color_showcase.dart';
import 'design_system/foundation/typography/showcase/typography_showcase.dart';
import 'design_system/components/button/showcase/button_showcase.dart';
import 'design_system/components/guide_box/showcase/guide_box_showcase.dart';
import 'design_system/components/checkbox/showcase/checkbox_showcase.dart';

void main() {
  runApp(const DspWidgetbook());
}

class DspWidgetbook extends StatelessWidget {
  const DspWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        WidgetbookFolder(
          name: 'Foundation',
          children: [
            WidgetbookLeafComponent(
              name: 'Colors',
              useCase: WidgetbookUseCase(
                name: 'Color Showcase',
                builder: (context) => const ColorShowcase(),
              ),
            ),
            WidgetbookLeafComponent(
              name: 'Typography',
              useCase: WidgetbookUseCase(
                name: 'Typography Showcase',
                builder: (context) => const TypographyShowcase(),
              ),
            ),
          ],
        ),
        WidgetbookFolder(
          name: 'Components',
          children: [
            WidgetbookLeafComponent(
              name: 'Buttons',
              useCase: WidgetbookUseCase(
                name: 'Button Showcase',
                builder: (context) => const ButtonShowcase(),
              ),
            ),
            WidgetbookLeafComponent(
              name: 'Guide Box',
              useCase: WidgetbookUseCase(
                name: 'Guide Box Showcase',
                builder: (context) => const GuideBoxShowcase(),
              ),
            ),
            WidgetbookLeafComponent(
              name: 'Checkbox',
              useCase: WidgetbookUseCase(
                name: 'Checkbox Showcase',
                builder: (context) => const CheckboxShowcase(),
              ),
            ),
          ],
        ),
      ],
      addons: [
        ThemeAddon<DspThemeData>(
          themes: [
            WidgetbookTheme(name: 'Light', data: DspThemeData.light),
            WidgetbookTheme(name: 'Dark', data: DspThemeData.dark),
          ],
          themeBuilder: (context, theme, child) => DspTheme(
            data: theme,
            child: ColoredBox(
              color: theme.colors.backgroundPrimary,
              child: child,
            ),
          ),
        ),
        DeviceFrameAddon(
          devices: [
            Devices.ios.iPhone13,
            Devices.ios.iPad,
            Devices.android.samsungGalaxyS20,
          ],
        ),
        InspectorAddon(),
      ],
    );
  }
}
