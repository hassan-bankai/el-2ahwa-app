// import 'package:flutter/material.dart';
// import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';

// class PartySectionCard extends StatelessWidget {
//   final GameSectionEntity game;

//   const PartySectionCard({super.key, required this.game});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Container(
//         height: 114,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppSpacing.AppSpacing.radiusXl),
//           color: const Color(0xFF322820),
//           border: Border.all(color: const Color(0xFF4A3D2F), width: 1),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             SizedBox(width: 16),
//             Container(
//               height: 40,
//               width: 40,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: const Color(0xFF474B31),
//               ),
//               child: IconButton(
//                 icon: const Icon(Icons.play_arrow, color: Color(0xFFB7BB9A)),
//                 onPressed: () {
//                   // Handle play button press
//                 },
//               ),
//             ),
//             Spacer(),
//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   game.title,
//                   style: const TextStyle(
//                     color: Color(0xFFF2BE8C),
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Text(
//                       game.difficulty,
//                       style: const TextStyle(
//                         color: Color(0xFFD4C4B7),
//                         fontSize: 14,
//                       ),
//                     ),
//                     SizedBox(width: 4),
//                     Icon(
//                       Icons.speed_outlined,
//                       color: Color(0xFFD4C4B7),
//                       size: 16,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       game.playersCount,
//                       style: const TextStyle(
//                         color: Color(0xFFD4C4B7),
//                         fontSize: 14,
//                       ),
//                     ),
//                     SizedBox(width: 4),
//                     Icon(
//                       Icons.people_outline_rounded,
//                       color: Color(0xFFD4C4B7),
//                       size: 16,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.network(
//                   game.imageUrl,
//                   height: 80,
//                   width: 80,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
