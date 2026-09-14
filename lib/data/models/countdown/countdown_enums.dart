/// Which holiday the main counter targets. User-toggleable per spec
/// ("days until Christmas (and optionally Christmas Eve) - user toggle").
enum CountdownTarget { christmasDay, christmasEve }

/// Visual style of the countdown display, picked in Personalization.
enum CountdownDisplayStyle { modern, classic, minimal, festive }

/// Illustrated background scene behind the countdown.
enum BackgroundScene {
  santaAndReindeer,
  decoratedTree,
  fireplace,
  snowman,
  snowyLandscape,
  aurora,
}

/// Accent color theme applied to the countdown digits/highlights.
enum CountdownColorTheme { classicRedGreen, goldWinter, iceBlue, candyCane }

/// Snow particle density, also acts as the "off" state for reduce-motion.
enum SnowDensity { off, light, medium, heavy }
