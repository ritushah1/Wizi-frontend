import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:hrms/provider/permission/permission_provider.dart';

class BirthdayMessageScreen extends StatefulWidget {
  final String name, image, number, dob;
  const BirthdayMessageScreen({
    Key? key,
    required this.name,
    required this.image,
    required this.number,
    required this.dob,
  }) : super(key: key);

  @override
  State<BirthdayMessageScreen> createState() => _BirthdayMessageScreenState();
}

class _BirthdayMessageScreenState extends State<BirthdayMessageScreen> {
  bool _loading = false;
  int? totalCount = 0;
  var scrollController = ScrollController();

  var messagelist = [
    'May your birthday be the start of a year filled with good luck, good health and much happiness.',
    'Wishing you much happiness on your special day. Have an unforgettable birthday.',
    'Wishing you a day full of laughter and happiness and a year that brings you much success.',
    'May all life’s blessings be yours, on your birthday and always.',
    'Wishing you a happy birthday, a wonderful year and success in all you do.',
    'It seems such a great day to say we feel so lucky that you came our way! Happy Birthday to you! Make it grand!',
    'The warmest wishes to a great member of our team. May your special day be full of happiness, fun and cheer!',
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Birthday Message',
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Scrollbar(
        thickness: 7,
        radius: const Radius.circular(10),
        child: Stack(
          children: [
            Visibility(
                visible: !_loading,
                child: messagelist.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Stack(
                              children: [
                                Container(
                                  width: responsiveUi().adjustWidth(width) * 0.40,
                                  height: responsiveUi().adjustHeight(height) * 0.30,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white10,
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: responsiveUi().IncreaseWidth(width) / 02,
                                      height: responsiveUi().IncreaseHeight(height) / 05,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        shape: BoxShape.circle,
                                      ),
                                      child: widget.image == null || widget.image == 'null' || widget.image == ''
                                          ? Icon(
                                              Icons.cake,
                                              size: responsiveUi().adjustWidth(width) * 0.10,
                                            )
                                          : CircleAvatar(
                                              backgroundImage: NetworkImage(
                                                "${AppColors.baseURL}uploads/user/photo/" + widget.image.toString(),
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: responsiveUi().adjustWidth(width) * 0.01,
                                  top: responsiveUi().adjustHeight(height) * 0.19,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.asset(
                                      "assets/images/Group 378.png",
                                      width: responsiveUi().IncreaseWidth(width) * 0.10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: responsiveUi().adjustHeight(height) * 0.01,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Wishing you a very Happy Birthday\n${widget.name ?? ''}",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: responsiveUi().adjustWidth(width) * 0.040,
                                  fontFamily: 'NunitoSans',
                                  letterSpacing: 2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: responsiveUi().adjustHeight(height) * 0.05,
                          ),
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              controller: scrollController,
                              itemCount: messagelist.length,
                              itemBuilder: (context, index) {
                                return messages(context, index);
                              },
                            ),
                          )
                        ],
                      )
                    : const EmptyWidget(msg: 'No data available!')),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  Widget messages(context, index) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: responsiveUi().adjustWidth(width) * 0.02,
            right: responsiveUi().adjustWidth(width) * 0.02,
            top: responsiveUi().adjustHeight(height) * 0.01,
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      messagelist[index],
                      style: TextStyle(
                        fontSize: responsiveUi().adjustWidth(width) * 0.040,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                  SizedBox(
                    width: responsiveUi().adjustWidth(width) * 0.040,
                  ),
                  if (Provider.of<PermissionProvider>(context, listen: false).sendBirthdayWishVisible)
                    IconButton(
                      onPressed: () async {
                        final phone = "+91${widget.number}";
                        final message = Uri.encodeComponent(messagelist[index]);

                        final whatsappUrl = Uri.parse("whatsapp://send?phone=$phone&text=$message");

                        try {
                          if (await canLaunchUrl(whatsappUrl)) {
                            await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
                          } else {
                            // fallback (optional)
                            final webUrl = Uri.parse("https://wa.me/$phone?text=$message");
                            await launchUrl(webUrl, mode: LaunchMode.externalApplication);
                          }
                        } catch (e) {
                          debugPrint(e.toString());
                        }
                      },
                      icon: Icon(
                        Icons.send,
                        size: responsiveUi().adjustWidth(width) / 20,
                      ),
                    )
                ],
              ),
              const Divider(thickness: 1.5),
            ],
          ),
        ),
      ],
    );
  }
}
