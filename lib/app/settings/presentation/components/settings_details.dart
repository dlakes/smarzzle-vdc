import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarzzle_app/app/settings/domain/bloc/settings_bloc.dart';

class SettingsDetails extends StatelessWidget {
  final icon;
  final title;

  SettingsDetails({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => SettingsBloc(),
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 20.0, right: 40.0, top: 20.0, bottom: 20.0),
                  child: GestureDetector(
                    onTap: () {
                      // Your click event handling code here
                      //log.d(title);

                      // Dispatch event to BLoC
                      BlocProvider.of<SettingsBloc>(context)
                          .add(LoadPersonalInfoEvent(title));
                      //navidateSettings(title);
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          width: 24.0,
                          height: 24.0,
                          child: SvgPicture.asset(icon),
                        ),
                        SizedBox(width: 30),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: const Color(0XFFE7E7E7),
                  height: 2,
                  width: 1000,
                ),
              ],
            );
          },
        ));
  }
}


// void navidateSettings(String value) {

//   if(value == "My Accounts") {
//       Get.to(() => PersonalInfo());
//   }
//   else if(value == "Security Settings") {
//     Get.to(() => SecuritySetting());
//   }

//   else{

//   }
  
// }