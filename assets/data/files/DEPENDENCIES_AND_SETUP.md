# Street View 360 Screen - Dependencies & Setup Guide

## Required Packages

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.5
  google_street_view: ^2.0.0  # For Street View panorama
  url_launcher: ^6.1.8         # For opening Google Maps
  permission_handler: ^11.4.3  # For location permissions
  geolocator: ^9.0.2           # For getting device location
  
dev_dependencies:
  flutter_test:
    sdk: flutter
```

## Installation

```bash
flutter pub get
```

## Required Platform Configuration

### Android (`android/app/build.gradle`)

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

### iOS (`ios/Podfile`)

Uncomment and set platform version:
```ruby
platform :ios, '12.0'
```

### Permissions

#### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
```

#### iOS (`ios/Runner/Info.plist`)

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location to show nearby Street View locations</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>This app needs your location to show nearby Street View locations</string>
```

## Google Maps API Setup

### Get API Key

1. Visit [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project
3. Enable these APIs:
   - Google Maps Platform
   - Street View Static API
   - Maps SDK for Android
   - Maps SDK for iOS
4. Create an API key (restrict to Android/iOS apps)

### Android Setup

**`android/app/src/main/AndroidManifest.xml`**

```xml
<application>
    <meta-data
        android:name="com.google.android.geo.API_KEY"
        android:value="YOUR_API_KEY_HERE" />
</application>
```

### iOS Setup

**`ios/Runner/Info.plist`**

```xml
<key>com.google.ios.API_KEY</key>
<string>YOUR_API_KEY_HERE</string>
```

## Integration in Your App

### 1. Update Navigation

In your `SevenWonderDetailScreen`, update the "View in 3D Globe" button:

```dart
// Replace the existing onTap in the 3D View Button
onTap: () => Get.to(
  () => StreetView360Screen(wonder: widget.wonder),
  transition: Transition.fadeInRight,
  duration: const Duration(milliseconds: 600),
),
```

### 2. Export the Controller

Make sure your main app initializes GetX properly in `main.dart`:

```dart
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // ... other config
      home: const MyHomePage(),
    );
  }
}
```

## Features Included

✅ **360° Panorama Rotation** - Full rotation support with touch gestures
✅ **Pinch to Zoom** - Zoom in/out with pinch gestures
✅ **Navigation Arrows** - Move through Street View locations
✅ **Responsive Design** - Adapts to all screen sizes
✅ **Glassmorphism UI** - Matches your existing design theme
✅ **Animations** - Smooth Hero, fade, and slide transitions
✅ **Loading State** - Shows loading indicator while panorama loads
✅ **Error Handling** - Graceful error UI with retry and Maps fallback
✅ **Floating Controls** - Compass, reset, zoom, fullscreen, location buttons
✅ **Location Permissions** - Requests location access for "My Location" feature
✅ **Coordinate Display** - Shows latitude/longitude in floating card
✅ **Dark Theme** - Consistent with your #0B132B, #1C2541 color scheme

## Floating Control Buttons

| Button | Function |
|--------|----------|
| 🧭 Compass | Resets bearing to 0° (north) |
| ⊕ Reset View | Resets zoom, tilt, and bearing to defaults |
| 🔍+ Zoom In | Increases zoom level |
| 🔍- Zoom Out | Decreases zoom level |
| ⛶ Fullscreen | Activates fullscreen mode (extensible) |
| 📍 My Location | Centers map on device location |

## Responsive Sizing

Uses your existing `ResponsiveHelper` class for:
- Button sizes and spacing
- Text scaling
- Padding and margins
- All animations respect device aspect ratio

## Error Handling

The screen gracefully handles:
- Street View unavailable at location
- Network connection issues
- Permission denial for location
- Missing image assets

## Customization Options

### Change Accent Color
```dart
const accentCyan = Color(0xFF00B4D8); // Edit this
```

### Adjust Animation Duration
```dart
_animationController = AnimationController(
  duration: const Duration(milliseconds: 800), // Change this
  vsync: this,
);
```

### Modify Blur Effect
```dart
filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // Increase/decrease
```

### Update Card Opacity
```dart
color: cardColor.withOpacity(0.55), // 0.0 - 1.0 scale
```

## Testing

Test on real devices with:
- Various screen sizes
- Low/high zoom levels
- Network interruptions
- Location permissions (granted/denied)
- Both portrait and landscape orientations

## Troubleshooting

**Street View not loading?**
- Verify API key is correct
- Check API is enabled in Google Cloud Console
- Ensure location has Street View coverage
- Check internet connection

**Location permission denied?**
- Grant permission in device settings
- Test with "Request Permission" button again

**Animations stuttering?**
- Reduce blur sigmaX/Y values
- Close other heavy apps
- Test on newer device

**Images not loading?**
- Verify image files exist in `assets/sevenWonder/`
- Check image names match JSON data
- Ensure pubspec.yaml assets are configured

## Performance Tips

- Images are cached after first load
- Panorama renders at optimal quality for device
- Floating buttons use efficient Positioned layout
- Hero animations are GPU-accelerated
- BackdropFilter is optimized for performance

---

**Version:** 1.0.0
**Last Updated:** July 2026
**Compatible with:** Flutter 3.10+, Dart 3.0+
