import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:njureel/pages/login/view/login_Page.dart';
import 'package:njureel/pages/mdp/view/Mdp_Page.dart';
import 'package:njureel/pages/profil/view/Profil.dart';
import 'package:njureel/pages/signUP/view/SignUp_Page.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';

class GNavBar extends StatelessWidget {
  const GNavBar({required this.onTabChange, super.key});
  final void Function(int)? onTabChange;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, right: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: GNav(
              curve: Curves.linearToEaseOut,
              color: Colors.grey,
              // tabBackgroundColor: Colors.blue,
              activeColor: Colors.blue,
              // tabBorderRadius: 20,
              padding: const EdgeInsets.all(18),
              iconSize: 25,
              onTabChange: (index) {
                switch (index) {
                  case 0:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Welcome(), // Redirige vers HomePage
                      ),
                    );
                    break;
                  case 1:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Login_Page(), // Redirige vers SearchPage
                      ),
                    );
                    break;
                  case 2:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SignUp_Page(), // Redirige vers OpportunitiesPage
                      ),
                    );
                    break;
                  case 3:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Mdp_Page(), // Redirige vers GroupsPage
                      ),
                    );
                    break;
                  case 4:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Profil(), // Redirige vers ChatsPage
                      ),
                    );
                    break;
                }
              },
              tabs: const [
                GButton(
                  margin: EdgeInsets.only(left: 6, top: 4, bottom: 4),
                  gap: 4,
                  icon: Icons.home,
                  // text: context.l10n.menuItemEstablishments,
                  textSize: 4,
                ),
                GButton(
                  margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                  gap: 4,
                  icon: Icons.favorite,
                  // text: context.l10n.menuItemIndividuals,
                ),
                GButton(
                  margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                  gap: 4,
                  icon: Icons.add,
                  // text: context.l10n.menuItemOpportunities,
                ),
                GButton(
                    margin: EdgeInsets.only(right: 6, top: 4, bottom: 4),
                    gap: 4,
                    icon:Icons.shopping_bag // text: context.l10n.menuItemFollowed,
                    ),
                GButton(
                  margin: EdgeInsets.only(right: 6, top: 4, bottom: 4),
                  gap: 4,
                  icon: Icons.person,
                  // text: "Chats",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
