import 'package:flutter/material.dart';
import '../models/UpdateModel.dart';

class UpdatesHorizontalList extends StatelessWidget {
  final List<UpdateModel> updates;

  const UpdatesHorizontalList({Key? key, required this.updates})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160, // enough space for card + name
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: updates.length + 1, // +1 for "Add Status"
        itemBuilder: (context, index) {
          if (index == 0) {
            // First item = Add Status
            final update = updates[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(borderRadius: BorderRadius.circular(16)),
                        Positioned(
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(update.contentUrl),
                            backgroundColor: Colors.green,
                            radius: 25,
                          ),
                        ),
                        Positioned(
                          bottom: 32,
                          right: 15,
                          child: CircleAvatar(
                            backgroundColor: Colors.green,
                            radius: 10,
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          child: const Text(
                            "Add status",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            );
          }

          final update = updates[index - 1]; // shift index for real data
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(update.avatarUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(borderRadius: BorderRadius.circular(16)),
                      Positioned(
                        top: 5,
                        left: 5,
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: update.isViewed
                                  ? Colors.grey
                                  : const Color(0xFF25D366),
                              width: 3,
                            ),
                          ),
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(update.contentUrl),
                            backgroundColor: Colors.green,
                            radius: 25,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 5,
                        child: Column(
                          children: [
                            const SizedBox(height: 6),
                            SizedBox(
                              width: 80,
                              child: Text(
                                update.userName,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
