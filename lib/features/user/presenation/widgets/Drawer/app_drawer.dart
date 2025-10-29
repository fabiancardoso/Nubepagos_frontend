
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import 'package:nubepagos/features/user/presenation/widgets/user_avatar/user_avatar.dart';
import 'package:nubepagos/widgets/state_manager/bottom_navigation_bar_state_manager.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  @override
  Widget build(BuildContext context) {
    SignInStateManager signInStateManager = Get.find();
    final NavigationBarStateManager navigationBarStateManager = Get.find();
    return Drawer(
      child: GetBuilder<SignInStateManager>(
        init: signInStateManager,
        builder: (_) {
          return ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GetBuilder<NavigationBarStateManager>(
                    init: navigationBarStateManager,
                    builder: (_) {
                      return Column(
                        children: [
                          DrawerHeader(child: Column(
                            children: [
                              ListTile(
                                leading: UserAvatar(),
                                title: Text("${signInStateManager.userModel!.name} ${signInStateManager.userModel!.lastname}"),
                                subtitle: Text(signInStateManager.userModel!.email),
                                trailing: Icon(Icons.arrow_forward_ios),
                                onTap: (){
                                  Get.toNamed(Routes.PROFILE);
                                },
                              ),
                            
                            ],
                          )),
                          ListTile(
                            leading: Icon(Icons.home,
                              color: navigationBarStateManager.currentIndex == 0? Colors.indigoAccent : Colors.white,
                            ),
                            title: Text("Home",
                             style: GoogleFonts.montserrat(
                              color: navigationBarStateManager.currentIndex == 0? Colors.indigoAccent : Colors.white
                             ),
                            ),
                            onTap: (){
                              navigationBarStateManager.goToHomePage();
                            },
                          )
                        ],
                      );
                    }
                  ),
                
                 
                ],
              )
            ],
          );
        }
      ),
    );
  }
}