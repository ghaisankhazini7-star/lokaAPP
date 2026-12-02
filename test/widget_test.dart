// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_application_ghaisan_9c_flutter/app.dart';
import 'package:flutter_application_ghaisan_9c_flutter/core/theme/app_colors.dart';
import 'package:flutter_application_ghaisan_9c_flutter/data/destination_data.dart';
import 'package:flutter_application_ghaisan_9c_flutter/widgets/asset_photo.dart';
import 'package:flutter_application_ghaisan_9c_flutter/widgets/network_photo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('splash opens login and empty login shows validation', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const JelajahNusantaraApp());
    expect(find.text('Jelajah\nNusantara'), findsOneWidget);
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).first).backgroundColor,
      AppColors.deepTeal,
    );
    final splashAsset = tester.widget<AssetPhoto>(
      find.byKey(const ValueKey('splash-destination-image')),
    );
    expect(splashAsset.assetPath, 'assets/brand/bali.webp');
    expect(AssetPhoto.cacheWidth, 800);
    final splashPhoto = tester.widget<Image>(
      find.descendant(
        of: find.byType(AssetPhoto).first,
        matching: find.byType(Image),
      ),
    );
    expect(splashPhoto.fit, BoxFit.cover);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Find your next moment in Indonesia.'), findsOneWidget);
    expect(find.byKey(const ValueKey('google-logo')), findsOneWidget);
    expect(find.byKey(const ValueKey('facebook-logo')), findsOneWidget);
    expect(
      tester.widget<Image>(find.byKey(const ValueKey('facebook-logo'))).image,
      isA<ResizeImage>().having(
        (image) => image.imageProvider,
        'imageProvider',
        isA<AssetImage>().having(
          (image) => image.assetName,
          'assetName',
          'assets/brand/facebook_logo.png',
        ),
      ),
    );
    expect(
      tester
          .widget<TextField>(find.byType(TextField).first)
          .decoration!
          .fillColor,
      AppColors.inputBackground,
    );

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email and password.'), findsOneWidget);
    await tester.tap(find.text('Google'));
    await tester.pumpAndSettle();
    expect(
      find.text('Google sign-in is unavailable until OAuth is configured.'),
      findsOneWidget,
    );
    ScaffoldMessenger.of(
      tester.element(
        find.text('Google sign-in is unavailable until OAuth is configured.'),
      ),
    ).hideCurrentSnackBar();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();
    expect(
      find.text('Password recovery is not available in this prototype.'),
      findsOneWidget,
    );
  });

  test(
    'destinations and tour cards use their matching bundled images',
    () async {
      const expectedAssets = {
        'Bali': 'assets/brand/bali.webp',
        'Raja Ampat': 'assets/brand/raja ampat.png',
        'Mount Bromo': 'assets/brand/bromo.jpg',
        'Labuan Bajo': 'assets/brand/labuan bajo.jpg',
        'Nusa Penida': 'assets/brand/nusa penida.jpg',
        'Lake Toba': 'assets/brand/lake toba.jpg',
      };

      expect(destinationsData, hasLength(expectedAssets.length));
      final tourImageUrls = <String>[];
      for (final destination in destinationsData) {
        final expectedAsset = expectedAssets[destination.name];
        expect(expectedAsset, isNotNull, reason: destination.name);
        expect(destination.imageAsset, expectedAsset);
        expect(destination.tours, isNotEmpty);
        for (final tour in destination.tours) {
          expect(tour.imageUrl, startsWith('https://'));
          tourImageUrls.add(tour.imageUrl);
        }
        expect(
          (await rootBundle.load(destination.imageAsset)).lengthInBytes,
          greaterThan(0),
          reason: destination.imageAsset,
        );
      }
      expect(tourImageUrls.toSet(), hasLength(tourImageUrls.length));
    },
  );

  testWidgets('remote tour photos use cache sizing and a soft placeholder', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SizedBox(
          width: 240,
          height: 120,
          child: NetworkPhoto(url: 'https://example.test/tour.jpg'),
        ),
      ),
    );

    final photoFinder = find.byType(CachedNetworkImage);
    final photo = tester.widget<CachedNetworkImage>(photoFinder);
    expect(photo.memCacheWidth, 800);
    expect(photo.fadeInDuration, const Duration(milliseconds: 200));
    final placeholder = photo.placeholder!(
      tester.element(photoFinder),
      photo.imageUrl,
    );
    expect(
      placeholder,
      isA<ColoredBox>().having(
        (box) => box.color,
        'color',
        const Color(0xFFEAE5DC),
      ),
    );
  });

  testWidgets('category filter updates home and opens dynamic detail', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'profile.email': 'andrew@example.com',
      'profile.fullName': 'Andrew Smith',
    });
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'andrew@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).first).extendBody,
      isTrue,
    );
    final navBar = tester.widget<Container>(
      find.byKey(const ValueKey('floating-bottom-navigation')),
    );
    expect(navBar.constraints?.maxHeight, 64);
    expect(navBar.padding, const EdgeInsets.all(6));
    final activeIndicator = tester.widget<AnimatedContainer>(
      find.byKey(const ValueKey('active-nav-indicator')),
    );
    expect(activeIndicator.constraints?.maxHeight, 52);
    expect(activeIndicator.constraints?.maxWidth, 52);
    expect(find.text('Hello, Andrew'), findsOneWidget);
    expect(find.text('Explore new horizons'), findsOneWidget);

    // Tap Island category pill (visible on first row) and open Raja Ampat
    await tester.tap(find.text('Island'));
    await tester.pumpAndSettle();
    expect(find.text('Raja Ampat'), findsWidgets);

    // Open Detail for Raja Ampat
    await tester.tap(find.text('See More').first);
    await tester.pumpAndSettle();
    expect(find.text('Raja Ampat'), findsOneWidget);
    expect(find.text('Wayag Islands, West Papua'), findsOneWidget);
    expect(find.text('Upcoming tours'), findsOneWidget);
    expect(find.text('Wayag Lagoon'), findsOneWidget);

    // Toggle Read More
    await tester.tap(find.text('Read More'));
    await tester.pumpAndSettle();
    expect(find.text('Show Less'), findsOneWidget);

    // Back to Home
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Andrew'), findsOneWidget);
  });

  testWidgets('all destinations carousel swipes and snaps to next card', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'profile.email': 'andrew@example.com',
      'profile.fullName': 'Andrew Smith',
    });
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'andrew@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    final carousel = find.byKey(const ValueKey('all-destinations-carousel'));
    await tester.ensureVisible(carousel);
    await tester.pumpAndSettle();
    await tester.drag(carousel, const Offset(-260, 0));
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: carousel, matching: find.text('Raja Ampat')),
      findsOneWidget,
    );
  });

  testWidgets('favorites sync and profile logout returns to login', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'profile.email': 'andrew@example.com',
      'profile.fullName': 'Andrew Smith',
    });
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'andrew@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    // Save Bali via Explore tab
    await tester.tap(find.bySemanticsLabel('Explore'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('floating-bottom-navigation')),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Places'), findsOneWidget);
    expect(find.text('Bali'), findsOneWidget);

    // Check Profile UI-only menu SnackBar & Log Out
    await tester.tap(find.bySemanticsLabel('Profile'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('floating-bottom-navigation')),
      findsOneWidget,
    );
    expect(find.text('Andrew Smith'), findsOneWidget);
    expect(find.text('Explorer Member'), findsOneWidget);
    expect(find.byType(VerticalDivider), findsNWidgets(2));
    expect(find.text('App Settings'), findsOneWidget);
    expect(
      tester
          .widget<ColoredBox>(find.byKey(const ValueKey('profile-background')))
          .color,
      AppColors.background,
    );

    await tester.tap(find.text('Trip History'));
    await tester.pumpAndSettle();
    expect(
      find.text('Trip History is a UI preview in this prototype.'),
      findsOneWidget,
    );
    ScaffoldMessenger.of(
      tester.element(
        find.text('Trip History is a UI preview in this prototype.'),
      ),
    ).hideCurrentSnackBar();
    await tester.pumpAndSettle();

    final logoutButton = find.widgetWithText(FilledButton, 'Log Out');
    final profileList = find.byKey(const ValueKey('profile-scroll'));
    await tester.scrollUntilVisible(
      logoutButton,
      150,
      scrollable: find.descendant(
        of: profileList,
        matching: find.byType(Scrollable),
      ),
    );
    await tester.drag(profileList, const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('profile edits are saved locally and update the profile tab', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(360, 760);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const JelajahNusantaraApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'nadia@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'home should not overflow');

    await tester.tap(find.bySemanticsLabel('Profile'));
    await tester.pumpAndSettle();
    expect(
      tester.takeException(),
      isNull,
      reason: 'profile should not overflow',
    );
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    expect(
      tester.takeException(),
      isNull,
      reason: 'edit profile should not overflow',
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Nadia Putri');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'nadia@travel.test',
    );
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'Loves exploring Indonesia',
    );
    await tester.ensureVisible(find.text('Simpan Perubahan'));
    await tester.tap(find.text('Simpan Perubahan'));
    await tester.pumpAndSettle();

    expect(find.text('Nadia Putri'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Nadia'), findsOneWidget);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('profile.fullName'), 'Nadia Putri');
    expect(preferences.getString('profile.email'), 'nadia@travel.test');
    expect(preferences.getString('profile.bio'), 'Loves exploring Indonesia');
  });

  testWidgets(
    'floating bottom navigation bar fits cleanly without clipping across phone sizes',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'profile.email': 'andrew@example.com',
        'profile.fullName': 'Andrew Smith',
      });
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const JelajahNusantaraApp());
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField).at(0),
        'andrew@example.com',
      );
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      final navFinder = find.byKey(const ValueKey('floating-bottom-navigation'));
      final indicatorFinder = find.byKey(
        const ValueKey('active-nav-indicator'),
      );
      final navRect = tester.getRect(navFinder);
      final indicatorRect = tester.getRect(indicatorFinder);

      expect(navRect.height, 64);
      expect(navRect.left, 38);
      expect(320 - navRect.right, 38);
      expect(indicatorRect.width, 52);
      expect(indicatorRect.height, 52);
      expect(indicatorRect.left, navRect.left + 6);
      expect(indicatorRect.top, navRect.top + 6);
      expect(navRect.bottom - indicatorRect.bottom, 6);

      final indicatorBox = tester.widget<AnimatedContainer>(indicatorFinder);
      final decoration = indicatorBox.decoration! as BoxDecoration;
      expect(decoration.shape, BoxShape.circle);

      // Navigate across all primary tabs and verify zero overflow on 320x568.
      await tester.tap(find.bySemanticsLabel('Explore'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'no-match-query');
      await tester.pumpAndSettle();
      expect(find.text('No destinations found'), findsOneWidget);
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Favorites'));
      await tester.pumpAndSettle();
      expect(find.text('No saved places yet'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Profile'));
      await tester.pumpAndSettle();
      final profileIndicatorRect = tester.getRect(indicatorFinder);
      expect(navRect.right - profileIndicatorRect.right, 6);
      expect(tester.takeException(), isNull);
    },
  );
}
