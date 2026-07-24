# Street View 360 Screen - Implementation Checklist

## 🚀 Quick Start

Choose your implementation path:

### Option A: Full Google Street View (Recommended)
- Use `streetview_360_screen.dart`
- Requires Google API setup
- Real 360° panorama navigation
- Full zoom and rotation capabilities

### Option B: Mock/Test Implementation (Development)
- Use `streetview_360_screen_mock.dart`
- No API keys needed
- Simulates panorama with image zoom
- Perfect for UI/UX testing

---

## ✅ Setup Checklist

### Step 1: Add Dependencies
- [ ] Add packages to `pubspec.yaml`
- [ ] Run `flutter pub get`
- [ ] Verify no dependency conflicts

### Step 2: Choose Implementation
- [ ] Decide between full API vs mock implementation
- [ ] Copy chosen screen file to your project
- [ ] Place in `/lib/office/sevenWonder/` directory

### Step 3: API Setup (Full Implementation Only)
- [ ] Create Google Cloud project
- [ ] Enable Street View Static API
- [ ] Enable Maps SDK for Android
- [ ] Enable Maps SDK for iOS
- [ ] Generate API key
- [ ] Add API key to AndroidManifest.xml
- [ ] Add API key to iOS Info.plist
- [ ] Test API key access

### Step 4: Platform Configuration

#### Android
- [ ] Set `minSdkVersion: 21` in build.gradle
- [ ] Set `targetSdkVersion: 34` in build.gradle
- [ ] Add location permissions to AndroidManifest.xml
- [ ] Add internet permission to AndroidManifest.xml
- [ ] Add Google API key to AndroidManifest.xml

#### iOS
- [ ] Set platform version to 12.0 in Podfile
- [ ] Add location permissions to Info.plist
- [ ] Add Google API key to Info.plist
- [ ] Run `pod install`

### Step 5: Navigation Integration
- [ ] Update SevenWonderDetailScreen
- [ ] Modify "View in 3D Globe" button onTap
- [ ] Use Get.to() with proper transition
- [ ] Test navigation flow

### Step 6: Testing
- [ ] Test on Android device
- [ ] Test on iOS device
- [ ] Test all screen sizes (small/large phones, tablets)
- [ ] Test landscape orientation
- [ ] Test all floating buttons
- [ ] Test gesture interactions (drag, pinch, long press)
- [ ] Test error states
- [ ] Test with location permission granted/denied
- [ ] Test with no Street View coverage
- [ ] Test network interruption scenarios

---

## 📁 File Structure

```
project_root/
├── lib/
│   └── office/
│       └── sevenWonder/
│           ├── model.dart                 (existing)
│           ├── controller.dart            (existing)
│           ├── responsive_ui.dart         (existing)
│           ├── sevenWonders_screen.dart   (existing)
│           ├── detail_screen.dart         (existing)
│           └── streetview_360_screen.dart (NEW)
├── android/
│   └── app/
│       ├── build.gradle                   (MODIFY)
│       └── src/main/AndroidManifest.xml   (MODIFY)
├── ios/
│   └── Runner/
│       ├── Podfile                        (MODIFY)
│       └── Info.plist                     (MODIFY)
├── pubspec.yaml                           (MODIFY)
└── assets/
    └── sevenWonder/                       (existing)
```

---

## 🔧 Code Changes Required

### In SevenWonderDetailScreen
**Find this code (around line 280):**
```dart
onTap: () {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Row(
        children: [
          Icon(Icons.public, color: Colors.white),
          SizedBox(width: 10),
          Text('3D Globe Feature Coming Soon!'),
        ],
      ),
      backgroundColor: cardColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      duration: const Duration(seconds: 2),
    ),
  );
},
```

**Replace with:**
```dart
onTap: () => Get.to(
  () => StreetView360Screen(wonder: widget.wonder),
  transition: Transition.fadeInRight,
  duration: const Duration(milliseconds: 600),
),
```

### Add Import to SevenWonderDetailScreen
```dart
import 'package:first_app/office/sevenWonder/streetview_360_screen.dart';
```

---

## 🎨 Customization Options

### Change Color Scheme
Edit these constants in `streetview_360_screen.dart`:
```dart
const backgroundColor = Color(0xFF0B132B);    // Primary bg
const cardColor = Color(0xFF1C2541);          // Secondary bg
const accentCyan = Color(0xFF00B4D8);         // Accent color
```

### Adjust Animation Timing
```dart
// In initState()
_animationController = AnimationController(
  duration: const Duration(milliseconds: 800), // Edit this
  vsync: this,
);
```

### Change Blur Effect
```dart
// In BackdropFilter widgets
filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // Increase/decrease
```

### Modify Card Opacity
```dart
// In bottom card decoration
color: cardColor.withOpacity(0.55), // 0.0 (transparent) to 1.0 (opaque)
```

### Adjust Button Size
```dart
// In _buildFloatingButton
padding: EdgeInsets.all(ResponsiveHelper.wp(3.2)), // Change this
```

---

## 🧪 Testing Scenarios

### Functional Tests
- [ ] Panorama loads at correct location
- [ ] Drag rotation works smoothly
- [ ] Pinch zoom responds correctly
- [ ] All buttons are clickable
- [ ] Navigation arrows work (full API only)
- [ ] Back button closes screen
- [ ] Screen handles orientation changes

### Error Handling Tests
- [ ] Shows loading indicator for 800-1200ms
- [ ] Displays error UI when Street View unavailable
- [ ] Retry button reloads panorama
- [ ] "Open in Google Maps" button works
- [ ] Error message is informative
- [ ] Handles network failures gracefully

### Gesture Tests
- [ ] Single tap (no action needed)
- [ ] Double tap (not implemented, but handled)
- [ ] Long press shows hint (mock version)
- [ ] Drag left/right rotates bearing
- [ ] Drag up/down changes tilt
- [ ] Pinch zoom works in all directions
- [ ] Swipe back gesture doesn't interfere

### Permission Tests
- [ ] Location permission request shows dialog
- [ ] Granted permission enables "My Location"
- [ ] Denied permission shows error snackbar
- [ ] Can retry permission request
- [ ] Works with permission pre-granted in settings

### Responsive Tests
- [ ] Small phone (320px width)
- [ ] Regular phone (375px width)
- [ ] Large phone (414px width)
- [ ] Tablet (600px+ width)
- [ ] Foldable phone (various sizes)
- [ ] Landscape orientation
- [ ] Notch/safe area handling

---

## 🐛 Troubleshooting

### Issue: "Panorama not loading"
**Solution:**
- [ ] Verify API key is correct
- [ ] Check API is enabled in Google Cloud Console
- [ ] Ensure location has Street View coverage
- [ ] Test location on Google Maps directly
- [ ] Check network connectivity
- [ ] Verify API key isn't restricted by IP/domain

### Issue: "Permissions always denied"
**Solution:**
- [ ] Check AndroidManifest.xml has permissions
- [ ] Check Info.plist has permission descriptions
- [ ] Verify permission_handler is up to date
- [ ] Test with "Clear App Data" on device
- [ ] Grant permission in device Settings manually
- [ ] Check app doesn't have revoked permissions

### Issue: "Images not loading in floating card"
**Solution:**
- [ ] Verify image files exist in `assets/sevenWonder/`
- [ ] Check image names match JSON data exactly
- [ ] Verify pubspec.yaml assets are configured:
  ```yaml
  assets:
    - assets/sevenWonder/
  ```
- [ ] Run `flutter clean && flutter pub get`
- [ ] Check file extensions (.webp, .png, etc.)

### Issue: "Animations stuttering"
**Solution:**
- [ ] Reduce BackdropFilter blur values (10-12 instead of 15)
- [ ] Close other heavy apps
- [ ] Test on newer device
- [ ] Check if GPU acceleration is enabled
- [ ] Profile with Flutter DevTools

### Issue: "Back button doesn't work"
**Solution:**
- [ ] Ensure GetX is properly initialized in main.dart
- [ ] Check MaterialApp is using GetMaterialApp
- [ ] Verify WillPopScope isn't blocking back gesture
- [ ] Test on actual device (not just emulator)

### Issue: "Screen too bright/dark"
**Solution:**
- [ ] Adjust container opacity values
- [ ] Modify gradient overlay opacity
- [ ] Change background color
- [ ] Test on different device brightness levels

---

## 📊 Performance Metrics

### Target Performance
- Load time: < 1.5 seconds
- Animation FPS: 60 FPS (90 FPS for 120Hz devices)
- Panorama rotation: Smooth and responsive
- Memory usage: < 150MB
- Battery drain: Minimal (screen off after inactivity)

### Performance Tips
- Images are cached after loading
- Use WebP format for smaller file sizes
- Avoid excessive BackdropFilter usage
- Keep animation duration to 600-800ms
- Use Obx() for reactive updates, not setState()

---

## 🚢 Deployment Checklist

Before releasing to production:
- [ ] Test on 5+ different devices
- [ ] Test on Android 6, 7, 8, 9, 10, 11, 12, 13, 14
- [ ] Test on iOS 12+
- [ ] Verify API key has appropriate restrictions
- [ ] Remove debug prints from code
- [ ] Check all error messages are user-friendly
- [ ] Verify app doesn't crash on "no Street View" locations
- [ ] Test with low battery mode enabled
- [ ] Test with data saver mode enabled
- [ ] Verify analytics/tracking is disabled in testing
- [ ] Add proper error logging for debugging
- [ ] Document any limitations for users
- [ ] Plan for API rate limits/costs
- [ ] Set up monitoring for API errors

---

## 📞 Support & Resources

### Official Documentation
- [Google Maps Platform](https://developers.google.com/maps)
- [Street View Static API](https://developers.google.com/maps/documentation/streetview/start)
- [Flutter GetX](https://pub.dev/packages/get)
- [Flutter Gesture Detection](https://api.flutter.dev/flutter/gestures/gestures-library.html)

### Related Packages
- `google_street_view` - Street View panorama widget
- `url_launcher` - Open Google Maps
- `permission_handler` - Handle permissions
- `geolocator` - Get device location

### Testing Tools
- Flutter DevTools (profiler, network, etc.)
- Android Studio emulator with Street View coverage
- iOS Simulator (Street View support varies)
- Real device testing on actual Street View locations

---

**Created:** July 2026
**Last Updated:** July 2026
**Version:** 1.0.0
