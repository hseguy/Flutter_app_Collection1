// import "package:flutter/material.dart";
//
// class conversation extends StatefulWidget {
//   const conversation({super.key});
//
//   @override
//   State<conversation> createState() => _conversationState();
// }
//
// class _conversationState extends State<conversation> {
//
//   Widget _buildConversationItem(String name, String? status) {
//     return ListTile(
//       leading: CircleAvatar(
//         child: Icon(Icons.person),
//       ),
//       title: Text(name),
//       subtitle: status != null ? Text(status) : null,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body: Column(
//         children:[
//           SizedBox(height: 60,),
//           padding(
//             padding:const EdgeInsets.all(10.0),
//             child: Row(
//               children: [
//                 Text("Conversations"),
//               ],
//             ),
//           ),
//           Container(
//             child: Row(
//               children: [
//                 Container(
//                     decoration:BoxDecoration(
//                     borderRadius:BorderRadius.circular(15),
//                       color:colors.black26
//
//                   )
//                 )
//                 clipRRect(
//                   borderRadius:BorderRadius.circular(15),
//                   child:Image.Network("xyz",fit:BoxFit.cover),
//                 )
//               ],
//             ),
//             column(
//               CrossAxisAlignment: CrossAxisAlignment.
//             )
//           )
//         ]
//       ),
//     );
//   }
// }
