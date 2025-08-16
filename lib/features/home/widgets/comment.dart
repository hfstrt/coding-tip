
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/common/styles/gradient_style.dart';
import 'package:flutter/material.dart';

Widget commentBottomSheet(context){
  return FractionallySizedBox(
    heightFactor: 0.75, // ✅ 75% of screen height
    child: GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        decoration: const BoxDecoration(
            gradient: appGradient,
          borderRadius: BorderRadius.vertical(top: Radius.circular(xLargeBorderRadius)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery
                  .of(context)
                  .viewInsets
                  .bottom,
            ),
            child: Column(
              children: [
                // Drag handle
                Container(
                  height: 4,
                  width: 40,
                  margin: const EdgeInsets.symmetric(vertical: mediumMargin),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(smallBorderRadius),
                  ),
                ),

                // Comments list
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: mediumPadding),
                    itemCount: 15, // Replace with your comments length
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?img=${index + 1}',
                          ),
                        ),
                        title: Text(
                          'User $index',
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          'This is comment $index',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      );
                    },
                  ),
                ),

                const Divider(height: 1, color: Colors.grey),

                // Comment input field
                Padding(
                  padding: const EdgeInsets.all(mediumPadding),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(xLargeBorderRadius),
                          ),
                          child: TextField(
                            style: const TextStyle(color: darkRed),
                            decoration: const InputDecoration(
                              hintText: 'Add a comment...',
                              hintStyle: TextStyle(color: lightRed),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: largePadding,
                                vertical: mediumPadding,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed: () {
                          // TODO: handle send
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}