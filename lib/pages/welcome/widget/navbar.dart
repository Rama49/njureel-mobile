import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:njureel/pages/login/view/login_Page.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';

class GNavBar extends StatelessWidget {
  const GNavBar({required this.onTabChange, super.key, required selectedIndex});
  final void Function(int)? onTabChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, right: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: GNav(

                //  padding: const EdgeInsets.all(18),

                  rippleColor:
                      Colors.blue, // tab button ripple color when pressed
                  hoverColor: Colors.blue, // tab button hover color
                  haptic: true, // haptic feedback
                  tabBorderRadius: 15,
                  tabActiveBorder: Border.all(
                      color: Colors.blue, width: 1), // tab button border
                  tabBorder: Border.all(
                      color: Colors.blue, width: 1), // tab button border
                  tabShadow: [
                    BoxShadow(
                        color: Colors.blue.withOpacity(1), blurRadius: 20)
                  ], // tab button shadow
                  curve: Curves.easeOutExpo, // tab animation curves
                  duration:
                      const Duration(milliseconds: 900), // tab animation duration
                  gap: 8, // the tab button gap between icon and text
                  activeColor: Colors.white, // selected icon and text color
                  iconSize: 24, // tab button icon size
                  tabBackgroundColor: Colors.blue
                      .withOpacity(0.1), // selected tab background color
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 5,), // navigation bar padding
               
                             // ignore: lines_longer_than_80_chars, avoid_print
                             onTabChange: (value) => {onTabChange!(value), print(value)},

                 tabs: [
            
                     GButton(
                      onPressed: (){
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                                      builder: (context) => const Login_Page(),);
                      },
                      icon: Icons.home,
                      text: '',
                    ),
                     GButton(
                      onPressed: (){
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                                      builder: (context) => const Login_Page(),);
                      },
                      icon: Icons.favorite,
                      text: '',
                    ),
                      GButton(
                      onPressed: (){
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                                      builder: (context) => const Login_Page(),);
                      },
                      icon: Icons.plus_one,
                      text: '',
                    ),
                    GButton(
                      onPressed: (){
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                                      builder: (context) => const Login_Page(),);
                      },
                      icon: Icons.search,
                      text: '',
                    ),
                     GButton(
                      onPressed: (){
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                                      builder: (context) => const Login_Page(),);
                      },
                      icon: Icons.person,
                      text: '',
                    )
                  ],)

              //  GNav(
              //   curve: Curves.linearToEaseOut,
              //   color: Colors.grey,
              //   tabBackgroundColor: Colors.blue,
              //   activeColor: Colors.white,
              //   padding: const EdgeInsets.all(18),
              //   iconSize: 25,
              //   onTabChange: (index) {
              //     switch (index) {
              //       case 0:
              //         Navigator.push(
              //           context,
              //           // ignore: inference_failure_on_instance_creation
              //           MaterialPageRoute(
              //             builder: (context) => const Welcome(),
              //           ),
              //         );
              //       case 1:
              //         Navigator.push(
              //           context,
              //           // ignore: inference_failure_on_instance_creation
              //           MaterialPageRoute(
              //             builder: (context) => const Favoris(),
              //           ),
              //         );
              //       case 2:
              //         Navigator.push(
              //           context,
              //           // ignore: inference_failure_on_instance_creation
              //           MaterialPageRoute(
              //             builder: (context) => const Welcome(),
              //           ),
              //         );
              //       case 3:
              //         Navigator.push(
              //           context,
              //           // ignore: inference_failure_on_instance_creation
              //           MaterialPageRoute(
              //             builder: (context) => const Chat(),
              //           ),
              //         );
              //       case 4:
              //         Navigator.push(
              //           context,
              //           // ignore: inference_failure_on_instance_creation
              //           MaterialPageRoute(
              //             builder: (context) => const Paramsprofil(),
              //           ),
              //         );
              //     }
              //   },
              //   tabs: const [
              //     GButton(
              //       margin: EdgeInsets.only(left: 6, top: 4, bottom: 4),
              //       gap: 4,
              //       icon: Icons.home,
              //       textSize: 4,
              //     ),
              //     GButton(
              //       margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
              //       gap: 4,
              //       icon: Icons.favorite,
              //     ),
              //     GButton(
              //       margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
              //       gap: 4,
              //       icon: Icons.add,
              //     ),
              //     GButton(
              //         margin: EdgeInsets.only(right: 6, top: 4, bottom: 4),
              //         gap: 4,
              //         icon: Icons
              //             .shopping_bag // text: context.l10n.menuItemFollowed,
              //         ),
              //     GButton(
              //       margin: EdgeInsets.only(right: 6, top: 4, bottom: 4),
              //       gap: 4,
              //       icon: Icons.person,
              //       // text: "Chats",
              //     ),
              //   ],
              // ),

              ),
        ],
      ),
    );
  }
}
