import 'dart:io';

import 'package:ShopSphere/common/widgets/layouts/grid_layout.dart';
import 'package:ShopSphere/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ShopSphere/common/widgets/texts/section_heading.dart';
import 'package:ShopSphere/features/shop/screens/all_products/all_products.dart';
import 'package:ShopSphere/features/shop/screens/home/widgets/home_categories.dart';
import 'package:ShopSphere/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:ShopSphere/features/shop/screens/home/widgets/shome_app_bar.dart';
import 'package:ShopSphere/utils/constants/colors.dart';
import 'package:ShopSphere/utils/constants/image_strings.dart';
import 'package:ShopSphere/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:fraud_sdk_flutter/fraud_sdk_flutter.dart';
import 'package:fraud_sdk_flutter/model/rule_action_dialog_theme.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header_container.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/local_storage/storage_utility.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Once per home page visit, not on every rebuild.
    getIntelligence();
  }

  /// Shows the SDK's native rule action dialog (WARNING / BLOCK) for the
  /// response of the most recent successful getIntelligence() call.
  Future<void> showRuleActionDialog() async {
    try {
      bool shown = false;
      if (Platform.isAndroid) {
        shown = await Sign3Intelligence.showRuleActionDialogAndroid(
          // Style defined in android/app/src/main/res/values/styles.xml
          themeStyleName: 'Theme.FraudSdk.RuleActionDialog',
        );
      } else if (Platform.isIOS) {
        shown = await Sign3Intelligence.showRuleActionDialogIos(
          theme: const RuleActionDialogTheme(
            surfaceColor: Color(0xFFFFFFFF),
            titleColor: Color(0xFF232323),
            messageColor: Color(0xFF2C2C2C),
            appTileColor: Color(0xFFF7F8F9),
            restrictedColor: Color(0xFFF44336),
            warningColor: Color(0xFF6200EE),
            restrictedButtonTextColor: Color(0xFFFFFFFF),
            warningButtonTextColor: Color(0xFF000000),
          ),
        );
      }
      print("TAG_RULE_ACTION_DIALOG_SHOWN: $shown");
    } catch (e) {
      print("TAG_RULE_ACTION_DIALOG_EXCEPTION: ${e.toString()}");
    }
  }

  Future<void> getIntelligence() async {
    try {
      var sign3IntelligenceResponse = await Sign3Intelligence.getIntelligence();
      // Response received -> let the SDK show its rule action dialog, if any.
      await showRuleActionDialog();
      if (Platform.isAndroid) {
        Fluttertoast.showToast(
          msg: "Request ID (Android): ${sign3IntelligenceResponse?.requestId}",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        print("TAG_RESPONSE_ANDROID: ${sign3IntelligenceResponse?.toJsonAndroid()}");
      } else {
        Fluttertoast.showToast(
          msg: "Request ID (iOS): ${sign3IntelligenceResponse?.requestId}",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        print("TAG_RESPONSE_IOS: ${sign3IntelligenceResponse?.toJsonIos()}");
      }
    } catch (e) {
      print("TAG_EXCEPTION: ${e.toString()}");
      // Handle the error message
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn =
        SLocalStorage.instance.readData<bool>('is_logged_in') ?? false;
    print("isLoggedIn: $isLoggedIn");

    return Scaffold(
        backgroundColor: SHelperFunctions.isDarkMode(context)
            ? SColors.black
            : SColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header with customised background
            SPrimaryHeaderContainer(
                child: Column(
              children: [
                /// App Bar
                const SHomeAppBar(),
                const SizedBox(
                  height: SSizes.spaceBtwSections,
                ),

                /// SearchBar
                SSearchContainer(
                  text: "Search in store",
                  onTap: () {},
                ),
                const SizedBox(
                  height: SSizes.spaceBtwSections,
                ),

                /// Categories, Header
                const Padding(
                  padding: EdgeInsets.only(left: SSizes.defaultSpace),
                  child: Column(
                    children: [
                      SSectionHeading(
                        title: "Popular Category",
                        showActionButton: false,
                        textColor: Colors.white,
                      ),
                      SizedBox(
                        height: SSizes.spaceBtwItems,
                      ),
                      SHomeCategories(),
                    ],
                  ),
                ),
                const SizedBox(
                  height: SSizes.spaceBtwSections,
                ),
              ],
            )),

            /// Body part - Slider Banner & Body Product
            Padding(
                padding: const EdgeInsets.all(SSizes.spaceBtwItems),
                child: Column(
                  children: [
                    /// Slider
                    const SPromoSlider(
                      banners: [
                        SImages.promoBanner1,
                        SImages.promoBanner2,
                        SImages.promoBanner3,
                      ],
                    ),
                    const SizedBox(
                      height: SSizes.spaceBtwSections,
                    ),
                    /// Heading
                     SSectionHeading(title: "Popular Products", onPressed: (){ Get.to(() => const AllProducts()); }),
                    const SizedBox(
                      height: SSizes.spaceBtwItems,
                    ),
                    /// Products
                    SGridLayout(itemCount: 4, itemBuilder: (_, index) =>
                              const SProductCardVertical())
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
