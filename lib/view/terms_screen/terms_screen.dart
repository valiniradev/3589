import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/global_widgets/mystery_holder_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../app_core/desing/assets.dart' show Assets;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;

class TermsOfUseScreen extends StatefulWidget {
  const TermsOfUseScreen({super.key});
  static const route = '/terms';

  @override
  State<TermsOfUseScreen> createState() => _TermsOfUseScreenState();
}

class _TermsOfUseScreenState extends State<TermsOfUseScreen> {
  late String _termsOgUseUrl;
  late InAppWebViewController _controller;

  @override
  void initState() {
    super.initState();
    _termsOgUseUrl =
        'https://doc-hosting.flycricket.io/country-riddle-terms-of-use/2e99f4cd-6244-4145-af54-d0823befdcf4/terms';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Background(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TopBarGroup(
                  titlePath: Assets.termsTitle,
                  leftIconPath: Assets.backIcon,
                  widget: SizedBox(height: 60),
                  leftIconCallback: context.pop,
                  rightIconPath: '',
                  rightIconCallback: () {},
                ),
                SizedBox(height: 20),

                MysteryHolderContainer(
                  height: constraints.maxHeight * 0.7,
                  width: constraints.maxWidth,
                  child: Padding(
                    padding: const EdgeInsets.all(56),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(
                        const Radius.circular(24.0),
                      ),

                      child: InAppWebView(
                        initialSettings: InAppWebViewSettings(
                          transparentBackground: true,
                          useShouldOverrideUrlLoading: true,
                          javaScriptEnabled: true,
                          javaScriptCanOpenWindowsAutomatically: true,
                          verticalScrollBarEnabled: false,
                          horizontalScrollBarEnabled: false,
                          cacheEnabled: true,
                          disableVerticalScroll: false,
                          disableHorizontalScroll: false,
                          supportZoom: true,
                          allowFileAccessFromFileURLs: true,
                          allowUniversalAccessFromFileURLs: true,
                          supportMultipleWindows: true,
                          domStorageEnabled: true,
                        ),
                        shouldOverrideUrlLoading: (controller, action) async {
                          return NavigationActionPolicy.ALLOW;
                        },
                        onWebViewCreated: (controller) {
                          _controller = controller;
                          _controller.loadUrl(
                            urlRequest: URLRequest(
                              url: WebUri.uri(Uri.parse(_termsOgUseUrl)),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
