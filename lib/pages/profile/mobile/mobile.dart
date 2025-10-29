import 'package:flutter/material.dart';
import 'package:nubepagos/pages/profile/widget/profile_view.dart';
import 'package:nubepagos/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';


class MobileProfilePage extends StatefulWidget {
  const MobileProfilePage({super.key});

  @override
  State<MobileProfilePage> createState() => _MobileProfilePageState();
}

class _MobileProfilePageState extends State<MobileProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Perfil"),
        
      ),

      body: ProfileView(platform: "mobile",leftPadding: 0, rightPadding: 0,buttonsWidth: MediaQuery.sizeOf(context).width/1.1618),
      bottomNavigationBar: AppBottomNavigationBar(),
    );
    
  }
}


