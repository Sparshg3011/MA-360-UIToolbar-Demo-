import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const UIToolbarDemoApp());
}

class UIToolbarDemoApp extends StatelessWidget {
  const UIToolbarDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
        title: 'iOS UIToolbar Demo',
        theme: CupertinoThemeData(
          primaryColor: CupertinoColors.activeBlue,
          scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
        ),
        home: UIToolbarHomePage());
  }
}

class UIToolbarHomePage extends StatelessWidget {
  const UIToolbarHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('UIToolbar Demo'),
      ),
      // We use a Stack to place the content and the absolute bottom UIToolbar with blur
      child: Stack(
        children: [
          // Content
          ListView.builder(
            itemCount: 40,
            itemBuilder: (context, index) {
              return CupertinoListTile(
                title: Text('Demo Item $index'),
                onTap: () {},
              );
            },
          ),

          // The UIToolbar overlaid at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: iOSUIToolbar(
              items: [
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(CupertinoIcons.left_chevron, size: 28),
                  onPressed: () {},
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(CupertinoIcons.right_chevron, size: 28),
                  onPressed: () {},
                ),
                const Spacer(),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(CupertinoIcons.share, size: 28),
                  onPressed: () {},
                ),
                const Spacer(),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(CupertinoIcons.book, size: 28),
                  onPressed: () {},
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(CupertinoIcons.square_on_square, size: 28),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A custom widget mimicking the native iOS UIToolbar
class iOSUIToolbar extends StatelessWidget {
  final List<Widget> items;

  const iOSUIToolbar({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    // Determine the bottom safe area to extend the blur behind the home indicator
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    const double toolbarHeight = 49.0;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30.0, sigmaY: 30.0),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xCCF9F9F9), // Semi-transparent system background
            border: Border(
              top: BorderSide(
                color: Color(0x4C000000), // hairline border color
                width: 0.0, // 0.0 width in Flutter natively renders a realistic hairline
              ),
            ),
          ),
          padding: EdgeInsets.only(
            bottom: bottomPadding,
            left: 16,
            right: 16,
          ),
          height: toolbarHeight + bottomPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: items,
          ),
        ),
      ),
    );
  }
}
