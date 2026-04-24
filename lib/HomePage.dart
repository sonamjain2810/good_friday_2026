import 'dart:async';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';
import 'package:good_friday_2026/utils/pass_data_between_screens.dart';
import 'package:good_friday_2026/widgets/CustomGradientImageTextWidget.dart';
import 'package:good_friday_2026/widgets/QuotesDesign1.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'AdManager/ad_manager.dart';
import 'Enums/project_routes_enum.dart';
import 'Singleton/project_manager.dart';
import 'data/Gifs.dart';
import 'data/Images.dart';
import 'data/Messages.dart';
import 'data/Quotes.dart';
import 'widgets/AppStoreAppsItemWidget1.dart';
import 'widgets/CustomFeatureCard.dart';
import 'utils/SizeConfig.dart';
import 'MyDrawer.dart';
import 'widgets/CustomBannerWidget.dart';
import 'widgets/DesignerContainer.dart';

// Height = 8.96
// Width = 4.14
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    implements ProjectListener, AdListener {
  String _authStatus = 'Unknown';

  BannerAd? _bannerAd;
  ProjectManager projectManager = ProjectManager.instance;
  AdManager adManager = AdManager.instance;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      initPlugin();
    });

    projectManager.listener = this;
    adManager.adListener = this;

    projectManager.startApp();
    adManager.loadAdsInAdManager();
    loadBannerAd();
  }

  void loadBannerAd() {
    _bannerAd = adManager.loadBannerAd(
      BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint("Banner Ad Loaded");

          setState(() {});
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint("Banner Failed: ${error.message}");
          ad.dispose();
        },
      ),
    );
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    debugPrint("Home Page: Dispose Called");
    projectManager.listener = null;
    adManager.adListener = null;
    super.dispose();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlugin() async {
    final TrackingStatus status =
        await AppTrackingTransparency.trackingAuthorizationStatus;
    setState(() => _authStatus = '$status');
    // If the system can show an authorization request dialog
    if (status == TrackingStatus.notDetermined) {
      // Show a custom explainer dialog before the system dialog
      await showCustomTrackingDialog(context);
      // Wait for dialog popping animation
      await Future.delayed(const Duration(milliseconds: 200));
      // Request system's tracking authorization dialog
      final TrackingStatus status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      setState(() => _authStatus = '$status');
    }

    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    debugPrint("UUID: $uuid");
  }

  Future<void> showCustomTrackingDialog(
    BuildContext context,
  ) async => await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: const Text('Dear User'),
      content: Text(
        'We care about your privacy and data security. We keep this app free by showing ads. '
        'Can we continue to use your data to tailor ads for you?\n\nYou can change your choice anytime in the app settings. '
        'Our partners will collect data and use a unique identifier on your device to show you ads.',
        style: Theme.of(context).textTheme.bodySmall,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Continue', style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: Theme.of(context).appBarTheme.toolbarTextStyle,
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            /*TriColorBackground(
                size: size, color: Colors.orangeAccent, isLeft: true),
            TriColorBackground(
                size: size, color: Colors.orangeAccent, isLeft: false),
            TopNBottomBackground(
                size: size, color: Colors.lightBlue, isTop: true),
            TopNBottomBackground(size: size, color: Colors.brown, isTop: false),*/
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [


                  // Messages Start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: true,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Center(
                            child: Text(
                              "Good Friday Wishes",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                            ),
                          ),
                        ),
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8.0)),
                          child: Row(
                            children: [
                              CustomGradientImageTextWidget(
                                size: size,
                                title: "English",
                                bodyText:
                                    "Sending my best wishes on\nthis holy occasion of\nGood Friday.\nMay your heart be filled\nwith kindness, joy, and\nhappiness.",
                                bottomText: "Tap For More",
                                color1: Colors.pinkAccent,
                                color2: Colors.pink,
                                isleft: true,
                                
                                    imageUrl:Images.imagesPath[46],
                                ontap: () {
                                  print("English Message Clicked");
                                    ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.messagesList.toString(),
                                  PassDataBetweenScreens("1", "1"),
                                );
                                  
                                },
                              ),
                              CustomGradientImageTextWidget(
                                size: size,
                                title: "Hindi",
                                bodyText: Messages.funnyData[4],
                                bottomText: "Tap For More",
                                color1: Colors.indigoAccent,
                                color2: Colors.indigo,
                                isleft: true,
                                imageUrl:Images.imagesPath[46],
                                ontap: () {
                                  print("Funny Message Clicked");
                                    ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.messagesList.toString(),
                                  PassDataBetweenScreens("4", "1"),
                                );
                                 
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Messages End
                  Divider(),

                  // Wish Creator Start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: false,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Greeting E-Card",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(SizeConfig.width(8)),
                        child: CustomBannerWidget(
                          size: MediaQuery.of(context).size,
                          imagePath: Gifs.gifsPath[20],
                          buttonText: "Create it",
                          topText: "Make Greetings Card for",
                          middleText: "Good Friday",
                          bottomText: "Share it With Your Friends",
                          onTap: () {
                            print("Meme Clicked");
                              ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.memeGenerator.toString(),
                                );
                          },
                        ),
                      ),
                    ],
                  ),

                  // Wish Creator End
                  Divider(),

                  //Image Start
                  Column(
                    children: [
                      DesignerContainer(
                        isLeft: false,
                        child: Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Good Friday Images",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(SizeConfig.width(8)),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: InkWell(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                CustomFeatureCard(
                                  size: size,
                                  imageUrl: Images.imagesPath[1],
                                  ontap: () {},
                                ),
                                CustomFeatureCard(
                                  size: size,
                                  imageUrl: Images.imagesPath[3],
                                  ontap: () {},
                                ),
                                CustomFeatureCard(
                                  size: size,
                                  imageUrl: Images.imagesPath[4],
                                  ontap: () {},
                                ),
                                CustomFeatureCard(
                                  size: size,
                                  imageUrl: Images.imagesPath[44],
                                  ontap: () {},
                                ),
                              ],
                            ),
                            onTap: () {
                              print("Images Clicked");
                              ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.imagesList.toString(),
                                );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Image End
                  Divider(),

                  // Status Start
                  DesignerContainer(
                    isLeft: true,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text(
                            "Best Status For Good Friday",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                CustomGradientImageTextWidget(
                                  size: size,
                                  title: "Status For Insta",
                                  bodyText:
                                      "He who has begun a\ngood work in you shall\nbring it to completion\nat the day of Jesus Christ.\nGood Friday",
                                  bottomText: "Read",
                                  color1: Colors.pinkAccent,
                                  color2: Colors.pink,
                                  isleft: false,
                                  imageUrl:Gifs.gifsPath[21],
                                  ontap: (){ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.statusList.toString(),
                                );},
                                ),
                                CustomGradientImageTextWidget(
                                  size: size,
                                  title: "Status for FB",
                                  bodyText:
                                      "The Lord lights up our way\ninto eternal bliss.\nGood Friday! May the Almighty\nGod Bless You on Good Friday!",
                                  bottomText: "Read",
                                  color1: Colors.indigoAccent,
                                  color2: Colors.indigo,
                                  isleft: false,
                                  imageUrl:Gifs.gifsPath[15],
                                  ontap: (){ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.statusList.toString(),
                                );},
                                ),
                                CustomGradientImageTextWidget(
                                  size: size,
                                  title: "Best Status",
                                  bodyText:
                                      "He showed us the way.\nHe has long been gone\nAnd yet in our hearts\nHis name shines on.\nWish u a Good Friday!",
                                  bottomText: "Read",
                                  color1: Colors.deepPurple,
                                  color2: Colors.deepPurpleAccent,
                                  isleft: false,
                                  imageUrl:Gifs.gifsPath[22],
                                  ontap: (){ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.statusList.toString(),
                                );},
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //Status End
                  Divider(),

                  // Shayari Start
                  DesignerContainer(
                    isLeft: true,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text(
                            "Good Friday Poems",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: QuotesDesign1(
                            size: size,
                            color: Colors.grey,
                            bodyText:
                                "The love of Lord on this day\nWho sacrificed and paved a way\nHe did this for our sins\nSo that good things prevail\nBow to him on this day\nIts Good Friday today!",
                            footerText: "Tap here to Read Poems",
                            ontap: () {
                              print("Shayari Clicked");
                                ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.shayariList.toString(),
                                );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Shayari End

                  //Divider(),
                  Divider(),

                  //Gifs Start
                  DesignerContainer(
                    isLeft: true,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text(
                            "Send Gifs",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: InkWell(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  CustomFeatureCard(
                                    size: size,
                                    imageUrl: Gifs.gifsPath[14],
                                    ontap: () {},
                                  ),
                                  CustomFeatureCard(
                                    size: size,
                                    imageUrl: Gifs.gifsPath[20],
                                    ontap: () {},
                                  ),

                                  CustomFeatureCard(
                                    size: size,
                                    imageUrl: Gifs.gifsPath[3],
                                    ontap: () {},
                                  ),
                                  CustomFeatureCard(
                                    size: size,
                                    imageUrl: Gifs.gifsPath[8],
                                    ontap: () {},
                                  ),
                                ],
                              ),
                              onTap: () {
                                print("Gifs Clicked");
                                  ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.gifsList.toString(),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Gifs End
                  Divider(),

                  // Quotes Start
                  DesignerContainer(
                    isLeft: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: Text(
                            "Good Friday Quotes",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(SizeConfig.width(8)),
                          child: QuotesDesign1(
                            size: size,
                            color: Colors.yellow,
                            bodyText: Quotes.quotesData[8],
                            footerText: "Tap here to Read Quotes",
                            ontap: () {
                              print("Quotes Clicked");
                              ProjectManager.instance.clickOnButton(
                                  ProjectRoutes.quotesList.toString(),
                                );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Quotes End
                  Divider(),

                  Padding(
                    padding: EdgeInsets.all(SizeConfig.width(8)),
                    child: Text(
                      "Apps From Developer",
                              style: Theme.of(context).appBarTheme.titleTextStyle,
                    ),
                  ),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: EdgeInsets.all(SizeConfig.width(8)),
                      child: Row(
                        children: <Widget>[
                          //Column1
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple117/v4/8f/e7/b5/8fe7b5bc-03eb-808c-2b9e-fc2c12112a45/mzl.jivuavtz.png/292x0w.jpg",
                                appTitle: "Good Morning Images & Messages",
                                appUrl:
                                    "https://apps.apple.com/us/app/good-morning-images-messages-to-wish-greet-gm/id1232993917",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is4-ssl.mzstatic.com/image/thumb/Purple114/v4/44/e0/fd/44e0fdb5-667b-5468-7b2f-53638cba539e/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/292x0w.jpg",
                                appTitle: "Birthday Status Wishes Quotes",
                                appUrl:
                                    "https://apps.apple.com/us/app/birthday-status-wishes-quotes/id1522542709",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple114/v4/7d/60/69/7d60694e-2e38-9403-80e8-bc3b7c7b5772/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/230x0w.webp",
                                appTitle: "Good Night Gif Image Quote Sm‪s‬",
                                appUrl:
                                    "https://apps.apple.com/us/app/good-night-gif-image-quote-sms/id1527002426",
                              ),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),
                          //Column2
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is2-ssl.mzstatic.com/image/thumb/Purple124/v4/e9/96/64/e99664d3-1083-5fac-6a0c-61718ee209fd/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-7.png/292x0w.jpg",
                                appTitle: "Weight Loss My Diet Coach Tips",
                                appUrl:
                                    "https://apps.apple.com/us/app/weight-loss-my-diet-coach-tips/id1448343218",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is2-ssl.mzstatic.com/image/thumb/Purple127/v4/5f/7c/45/5f7c45c7-fb75-ea39-feaa-a698b0e4b09e/pr_source.jpg/292x0w.jpg",
                                appTitle: "English Speaking Course Grammar",
                                appUrl:
                                    "https://apps.apple.com/us/app/english-speaking-course-learn-grammar-vocabulary/id1233093288",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is4-ssl.mzstatic.com/image/thumb/Purple128/v4/50/ad/82/50ad82d9-0d82-5007-fcdd-cc47c439bfd0/AppIcon-0-1x_U007emarketing-0-85-220-10.png/292x0w.jpg",
                                appTitle: "English Hindi Language Diction",
                                appUrl:
                                    "https://apps.apple.com/us/app/english-hindi-language-diction/id1441243874",
                              ),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),

                          //Column3
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is3-ssl.mzstatic.com/image/thumb/Purple114/v4/b6/3d/cd/b63dcde0-b4db-d05b-7025-e879a338049a/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/230x0w.webp",
                                appTitle: "Sorry Forgive Card Status Gif‪s",
                                appUrl:
                                    "https://apps.apple.com/us/app/sorry-forgive-card-status-gifs/id1549696526",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple118/v4/79/1e/61/791e61de-500c-6c97-3947-8abbc6b887e3/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-7.png/292x0w.jpg",
                                appTitle: "Bangladesh Passport Visa Biman",
                                appUrl:
                                    "https://apps.apple.com/us/app/bangladesh-passport-visa-biman/id1443074171",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple126/v4/dd/34/c3/dd34c3e8-5c9f-51aa-a3eb-3a203f5fd49b/AppIcon-0-1x_U007emarketing-0-0-GLES2_U002c0-512MB-sRGB-0-0-0-85-220-0-0-0-10.png/292x0w.jpg",
                                appTitle: "Complete Spoken English Course",
                                appUrl:
                                    "https://apps.apple.com/us/app/complete-spoken-english-course/id1440118617",
                              ),
                            ],
                          ),
                          SizedBox(width: SizeConfig.width(3)),

                          //Column4
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple114/v4/9a/52/7a/9a527a0e-ca83-ecba-5f1b-336057d7a48b/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/230x0w.webp",
                                appTitle: "Anniversary Wishes Gif Image‪s",
                                appUrl:
                                    "https://apps.apple.com/us/app/anniversary-wishes-gif-images/id1527002955",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is4-ssl.mzstatic.com/image/thumb/Purple91/v4/f0/84/d7/f084d764-79a8-f6d1-3778-1cb27fabb8bd/pr_source.png/292x0w.jpg",
                                appTitle: "Egg Recipes 100+ Recipes",
                                appUrl:
                                    "https://apps.apple.com/us/app/egg-recipes-100-recipes-collection-for-eggetarian/id1232736881",
                              ),
                              Divider(),
                              AppStoreAppsItemWidget1(
                                imageUrl:
                                    "https://is1-ssl.mzstatic.com/image/thumb/Purple124/v4/89/1b/44/891b44e5-bbb3-a530-0f97-011c226d79e1/AppIcon-1x_U007emarketing-0-7-0-0-85-220.png/230x0w.webp",
                                appTitle: "Thank You Greetings Card Make‪r‬",
                                appUrl:
                                    "https://apps.apple.com/us/app/thank-you-greetings-card-maker/id1552601152",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      drawer: MyDrawer(),
    );
  }

  @override
  void moveToScreen(String s, [PassDataBetweenScreens? object]) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      Navigator.of(context).pushNamed(s, arguments: object);
    });
  }

  @override
  void moveToScreenAfterAd(String s, [PassDataBetweenScreens? object]) {
    Navigator.of(context).pushNamed(s, arguments: object);
  }

  @override
  void showAd(String s, [PassDataBetweenScreens? object]) {
    AdManager.instance.showInterstitialAd(s, object);
  }
}

