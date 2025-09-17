import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rankup/config/assets_path/image_asset_path.dart';
import 'package:rankup/config/theme_constants.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
    this.showLogo = false,
    this.safeArealeft = true,
    this.safeAreaRight = true,
    this.safeAreaBottom = true,
    this.safeAreaMinimum = EdgeInsets.zero,
    this.safeAreaMaintainBottomViewPadding = false,
    this.appBarTitle,
    this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.floatingActionButtonAnimator,
    this.persistentFooterButtons,
    this.persistentFooterAlignment = AlignmentDirectional.centerEnd,
    this.drawer,
    this.onDrawerChanged,
    this.endDrawer,
    this.onEndDrawerChanged,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.backgroundColor = abyssBlue,
    this.resizeToAvoidBottomInset,
    this.primary = true,
    this.drawerEnableOpenDragGesture = true,
    this.endDrawerEnableOpenDragGesture = true,
    this.showAppBarBalance = true,
  });

  final bool safeArealeft;
  final bool safeAreaRight;
  final bool safeAreaBottom;
  final bool showLogo;
  final EdgeInsets safeAreaMinimum;
  final bool safeAreaMaintainBottomViewPadding;
  final String? appBarTitle;
  final Widget? body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final FloatingActionButtonAnimator? floatingActionButtonAnimator;
  final List<Widget>? persistentFooterButtons;
  final AlignmentDirectional persistentFooterAlignment;
  final Widget? drawer;
  final DrawerCallback? onDrawerChanged;
  final Widget? endDrawer;
  final DrawerCallback? onEndDrawerChanged;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool primary;
  final bool drawerEnableOpenDragGesture;
  final bool endDrawerEnableOpenDragGesture;
  final bool showAppBarBalance;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      left: safeArealeft,
      top: false,
      right: safeAreaRight,
      bottom: safeAreaBottom,
      minimum: safeAreaMinimum,
      maintainBottomViewPadding: safeAreaMaintainBottomViewPadding,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: body,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        floatingActionButtonAnimator: floatingActionButtonAnimator,
        persistentFooterButtons: persistentFooterButtons,
        persistentFooterAlignment: persistentFooterAlignment,
        drawer: drawer,
        onDrawerChanged: onDrawerChanged,
        endDrawer: endDrawer,
        onEndDrawerChanged: onEndDrawerChanged,
        bottomNavigationBar: bottomNavigationBar,
        bottomSheet: bottomSheet,
        backgroundColor: backgroundColor,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        primary: primary,
        drawerEnableOpenDragGesture: drawerEnableOpenDragGesture,
        endDrawerEnableOpenDragGesture: endDrawerEnableOpenDragGesture,
      ),
    );
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context) {
    if (appBarTitle == null && !showLogo) return null;

    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: Container(
        decoration: const BoxDecoration(
          gradient: splashGradient,
          border: Border(
            bottom: BorderSide(color: systemBlue, width: 1.2),
          ),
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          automaticallyImplyLeading: true,
          title: appBarTitle != null
              ? Text(
                  appBarTitle!,
                  style: const TextStyle(
                    color: systemBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    shadows: [
                      Shadow(
                        color: systemBlue20,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                )
              : null,
          actions: _buildActions(),
          flexibleSpace: showLogo
              ? Center(
                  child: Image.asset(
                    ImageAssetPath.appIconNoBg,
                  ),
                )
              : null,
          iconTheme: const IconThemeData(color: systemWhite),
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
    );
  }

  List<Widget>? _buildActions() {
    // if (ServiceLocator.authService.isAuthenticated &&
    //     Get.isRegistered<WalletBalanceController>() &&
    //     showAppBarBalance) {
    //   return [
    //     Center(
    //       child: Container(
    //         margin: const EdgeInsetsDirectional.only(end: 20),
    //         child: FloatingWalletBalanceView(key: UniqueKey()),
    //       ),
    //     ),
    //   ];
    // }
    return null;
  }
}
