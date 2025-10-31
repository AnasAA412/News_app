// import 'package:flutter/material.dart';



// class TopHeadlineDetailPage extends StatelessWidget {
//    final Article article;

//   const TopHeadlineDetailPage({super.key, required this.article});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(article.sourceName)),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (article.urlToImage != null)
//               Image.network(article.urlToImage!,
//                   width: double.infinity, height: 250, fit: BoxFit.cover),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text(
//                 article.title,
//                 style: const TextStyle(
//                     fontSize: 20, fontWeight: FontWeight.bold, height: 1.4),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Text(
//                 "By ${article.author ?? 'Unknown'} — ${article.publishedAt.toLocal().toString().split(' ')[0]}",
//                 style: const TextStyle(color: Colors.grey),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text(
//                 article.description ?? '',
//                 style: const TextStyle(fontSize: 16, height: 1.5),
//               ),
//             ),
//             if (article.content != null)
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Text(
//                   article.content!,
//                   style: const TextStyle(fontSize: 15, color: Colors.black87),
//                 ),
//               ),
//             const SizedBox(height: 20),
//             Center(
//               child: ElevatedButton.icon(
//                 onPressed: () async {
//                   // final uri = Uri.parse(article.url);
//                   // if (await canLaunchUrl(uri)) {
//                   //   await launchUrl(uri);
//                   // }
//                 },
//                 icon: const Icon(Icons.open_in_browser),
//                 label: const Text("Read Full Article"),
//               ),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
