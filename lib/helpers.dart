import 'constants.dart';

double calculateConstrainedWidth(double screenWidth) {
  return (screenWidth > desktopThreshold
          ? screenWidth * largeScreenPercentage
          : screenWidth)
      .clamp(0.0, maxWidth);
}
