import 'dart:io' show File;
import 'package:chicknguess/navigator/app_navigator.dart';
import 'package:chicknguess/view/global_widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart' show ImagePicker, ImageSource;

import '../../app_core/desing/assets.dart';
import '../../app_core/desing/colors.dart' show AppColors;
import '../../app_core/desing/styles.dart' show AppTextStyles;

import '../../app_core/desing/texts.dart' show AppTexts;
import '../global_widgets/background.dart' show Background;
import '../global_widgets/top_bar_group.dart' show TopBarGroup;
import 'bloc/account_bloc.dart'
    show ImageEvent, NameEvent, AccountBloc, AccountState;

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  static const route = '/account';

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  TextEditingController controller = TextEditingController();
  String accountName = '';
  String fromDBName = '';

  late File? _image;
  String imageToSave = '';
  final ImagePicker _imagePicker = ImagePicker();
  bool imageExist = false;
  bool nameExist = false;
  bool reset = false;

  _pickPhoto() async {
    final pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      _image = File(pickedImage.path);
      imageToSave = pickedImage.path.toString();
      imageExist = true;
      reset = true;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountBloc, AccountState>(
      builder: (context, state) {
        if (!reset && state.image.isNotEmpty) {
          _image = File(state.image);
          imageExist = true;
        }
        if (!reset && state.name.isNotEmpty) {
          fromDBName = state.name;
          nameExist = true;
        }
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Background(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TopBarGroup(
                      titlePath: Assets.profileTitle,
                      leftIconPath: Assets.backIcon,
                      widget: SizedBox(height: 60),
                      leftIconCallback: context.pop,
                      rightIconPath: '',
                      rightIconCallback: () {},
                    ),

                    Spacer(),
                    Container(
                      height: constraints.maxHeight * 0.4,
                      width: constraints.maxWidth * 0.99,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(Assets.menuHolder),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: SizedBox(
                        height: 400,
                        width: 300,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: AppColors.text.primary,
                                  ),
                                  borderRadius: BorderRadius.circular(70),
                                ),
                                child: CircleAvatar(
                                  maxRadius: 40,
                                  backgroundImage: imageExist
                                      ? Image.file(_image!).image
                                      : AssetImage(Assets.coin),
                                ),
                              ),
                            ),
                            SizedBox(height: 4),
                            Container(
                              height: 42,
                              width: 180,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 2,
                                  color: AppColors.text.primary,
                                ),
                                color: AppColors.accent.primary,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: TextButton(
                                onPressed: _pickPhoto,
                                child: Text(
                                  AppTexts.changePhoto,
                                  style: AppTextStyles.tinyBody(
                                    context,
                                  ).m.apply(color: AppColors.main.white),
                                ),
                              ),
                            ),
                            SizedBox(height: 14),
                            Text(
                              nameExist
                                  ? fromDBName
                                  : AppTexts.userName.toUpperCase(),
                              style: AppTextStyles.tinyBody(context).l.apply(),
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: AppColors.accent.primary,
                                  ),
                                  borderRadius: BorderRadius.circular(70),
                                ),
                                height: 60,
                                width: 240,
                                child: TextField(
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  controller: controller,
                                  maxLines: 1,
                                  maxLength: 16,
                                  decoration: InputDecoration(
                                    label: Text(AppTexts.enterName),
                                    contentPadding: EdgeInsets.only(
                                      left: 18,
                                      right: 18,
                                      bottom: 2,
                                    ),
                                    counterText: '',
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        style: BorderStyle.solid,
                                        width: 2,
                                        color: AppColors.main.white,
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        style: BorderStyle.solid,
                                        width: 2,
                                        color: AppColors.main.white,
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    fillColor: AppColors.main.white,
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        style: BorderStyle.solid,
                                        width: 2,
                                        color: AppColors.accent.primary,
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    filled: true,
                                  ),
                                  cursorColor: AppColors.main.grey,
                                  keyboardType: TextInputType.name,
                                  textDirection: TextDirection.ltr,
                                  style: AppTextStyles.tinyBody(
                                    context,
                                  ).s.apply(color: AppColors.main.background),
                                  onChanged: (value) {
                                    setState(() {
                                      accountName = value;
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            AppButton(
                              imageBtn: Assets.btnRectBtn,
                              widget: Center(
                                child: IconButton(
                                  onPressed: () {
                                    if (accountName.isNotEmpty) {
                                      context.read<AccountBloc>().add(
                                        NameEvent(name: accountName),
                                      );
                                    }
                                    if (imageToSave.isNotEmpty) {
                                      context.read<AccountBloc>().add(
                                        ImageEvent(image: imageToSave),
                                      );
                                    }
                                    context.pop();
                                  },
                                  icon: Text(
                                    AppTexts.save,
                                    style: AppTextStyles.buttonBody(context).m,
                                  ),
                                ),
                              ),

                              height: 70,
                              width: 160,
                            ),
                            Spacer(flex: 2),
                          ],
                        ),
                      ),
                    ),
                    Spacer(flex: 2),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
