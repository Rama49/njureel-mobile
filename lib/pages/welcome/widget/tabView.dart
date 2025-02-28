// import 'package:flutter/material.dart';
// import 'package:njureel/gen/assets.gen.dart';
// import 'package:njureel/pages/welcome/view/Welcome.dart';

// class Tabview extends StatelessWidget {
//   const Tabview({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Onglets de navigation
//         const TabBar(
//           tabs: [
//             Tab(icon: Icon(Icons.feed_sharp), text: 'Feeds'),
//             Tab(icon: Icon(Icons.media_bluetooth_off), text: 'Medias'),
//             Tab(icon: Icon(Icons.local_activity), text: 'Activity'),
//             Tab(icon: Icon(Icons.feed_sharp), text: 'Feeds'),
//             Tab(icon: Icon(Icons.media_bluetooth_off), text: 'Medias'),
//             Tab(icon: Icon(Icons.local_activity), text: 'Activity'),
//           ],
//         ),
//         // Contenu des onglets
//         SizedBox(
//           height: 1000, // Hauteur de la vue des onglets
//           child: TabBarView(
//             children: [
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return SizedBox(
//                     height: constraints.maxHeight, // Contraint la hauteur
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 ClipOval(
//                                   child: Image.asset(
//                                     Assets.image.person.path,
//                                     width: 50,
//                                     height: 50,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 10),
//                                 const Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Batman',
//                                       style: TextStyle(
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Text('by @grantm'),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const Text('29sec'),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         const Text(
//                           'The interior of our skulls contains a portal to infinity.',
//                         ),
//                         const SizedBox(height: 10),
//                         const Row(
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.only(right: 20),
//                               child: Icon(Icons.favorite_outline_outlined),
//                             ),
//                             Icon(Icons.repeat),
//                           ],
//                         ),
//                         const Expanded(
//                           child: Welcome(),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return const Column(
//                     children: [
//                       Text(
//                         "Ensemble, construisons un avenir durable où innovation, qualité et engagement se rencontrent pour offrir des solutions qui transforment les défis d'aujourd'hui en opportunités de demain.",
//                       ),
//                       Welcome(),
//                     ],
//                   );
//                 },
//               ),
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return const Column(
//                     children: [
//                       Text(
//                         "Ensemble, construisons un avenir durable où innovation, qualité et engagement se rencontrent pour offrir des solutions qui transforment les défis d'aujourd'hui en opportunités de demain.",
//                       ),
//                       Welcome(),
//                     ],
//                   );
//                 },
//               ),
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return const Column(
//                     children: [
//                       Text(
//                         "Ensemble, construisons un avenir durable où innovation, qualité et engagement se rencontrent pour offrir des solutions qui transforment les défis d'aujourd'hui en opportunités de demain.",
//                       ),
//                       Welcome(),
//                     ],
//                   );
//                 },
//               ),
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return const Column(
//                     children: [
//                       Text(
//                         "Ensemble, construisons un avenir durable où innovation, qualité et engagement se rencontrent pour offrir des solutions qui transforment les défis d'aujourd'hui en opportunités de demain.",
//                       ),
//                       Welcome(),
//                     ],
//                   );
//                 },
//               ),
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   return const Column(
//                     children: [
//                       Text(
//                         "Ensemble, construisons un avenir durable où innovation, qualité et engagement se rencontrent pour offrir des solutions qui transforment les défis d'aujourd'hui en opportunités de demain.",
//                       ),
//                       Welcome(),
//                     ],
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
