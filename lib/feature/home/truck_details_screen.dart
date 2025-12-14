import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../profile/profile_provider.dart';
import 'data_of_truck.dart';

class TruckDetailsScreen extends StatefulWidget {
  final Truck truck;

  const TruckDetailsScreen({super.key, required this.truck});

  @override
  _TruckDetailsScreenState createState() => _TruckDetailsScreenState();
}

class _TruckDetailsScreenState extends State<TruckDetailsScreen> {
  double _rating = 0; // للتقييم
  TextEditingController _commentController = TextEditingController(); // للتحكم في التعليقات

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  void dispose() {
    _commentController.dispose(); // تخلص من الـ controller عند الانتهاء
    super.dispose();
  }

 void _addComment() {
    final profile = Provider.of<ProfileProvider>(context, listen: false);
    final commentProvider = Provider.of<CommentProvider>(context, listen: false);

    setState(() {
      commentProvider.addComment(
        widget.truck.id, // معرّف الشاحنة الآن هو truck.id
        Comment(
          username: profile.username,
          userImage: profile.userImage,
          rating: _rating,
          comment: _commentController.text,
        ),
      );
      _commentController.clear();
    });
  }
 
  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);

    return Scaffold(
            backgroundColor: Colors.white,

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.truck.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white),
        ),
        backgroundColor: const Color(0xff1e4262),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.truck.imagePath, height: 200, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(
              widget.truck.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.access_time, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  widget.truck.workingHours,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.location_on, color: Color(0xff1e4262)),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => _launchUrl(widget.truck.locationUrl),
                  child: const Text(
                    "عرض الموقع",
                    style: TextStyle(fontSize: 14, color: Colors.blue, decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text("المنيو", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),

            // عرض المنيو
            ...widget.truck.menu.map((item) {
              return ListTile(
                leading: const Icon(Icons.fastfood, color: Color(0xff1e4262)),
                title: item.largePrice == null
                    ? Row(
                        children: [
                          Expanded(child: Text(item.name, style: const TextStyle(fontSize: 16), overflow: TextOverflow.ellipsis)),
                          const SizedBox(width: 8),
                          Text("السعر: ${item.smallPrice.toStringAsFixed(2)} ر.س", style: const TextStyle(fontSize: 14)),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: const TextStyle(fontSize: 16)),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text("صغير: ${item.smallPrice.toStringAsFixed(2)} ر.س", style: const TextStyle(fontSize: 14)),
                              const SizedBox(width: 10),
                              Text("كبير: ${item.largePrice?.toStringAsFixed(2)} ر.س", style: const TextStyle(fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
              );
            }).toList(),

            const SizedBox(height: 20),
            // إضافة تقييم النجوم
            Center(
              child: Text(
                "قيم هذا التراك",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff1e4262)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: RatingBar.builder(
                initialRating: _rating,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 60,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {
                  setState(() {
                    _rating = rating;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            // إضافة ملاحظة أو تعليق بعد التقييم
            Center(
              child: Text(
                "اترك تعليقاً",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff1e4262)),
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _commentController,
                decoration: const InputDecoration(
                  hintText: "أدخل تعليقك",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: Color(0xff1e4262)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff1e4262)),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff1e4262)),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                maxLines: 4,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _addComment,
                child: const Text("إرسال"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1e4262),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 40),
            // عرض التعليقات
            Center(
              child: const Text(
                "التعليقات",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(),

            // عرض التعليقات المحفوظة
             ...Provider.of<CommentProvider>(context).getComments(widget.truck.id).map((comment) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(comment.userImage),
                    ),
                    title: Text(comment.username),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RatingBar.builder(
                          initialRating: comment.rating,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 20,
                          itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                          itemBuilder: (context, _) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          onRatingUpdate: (rating) {},
                        ),
                        const SizedBox(height: 6),
                        Text(comment.comment),
                      ],
                    ),
                  ),
                  const Divider(color: Color.fromARGB(255, 218, 217, 217), thickness: 1, indent: 22, endIndent: 22),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class Comment {
  final String username;
  final String userImage;
  final double rating;
  final String comment;

  Comment({
    required this.username,
    required this.userImage,
    required this.rating,
    required this.comment,
  });
}

class CommentProvider with ChangeNotifier {
  Map<String, List<Comment>> comments = {};

  List<Comment> getComments(String truckId) {
    return comments[truckId] ?? []; 
  }

  void addComment(String truckId, Comment comment) {
    if (comments.containsKey(truckId)) {
      comments[truckId]!.add(comment);
    } else {
      comments[truckId] = [comment];
    }
    notifyListeners();
  }
}
