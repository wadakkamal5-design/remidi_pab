import 'package:flutter/material.dart';

class HeadlineBanner
    extends StatelessWidget {
  const HeadlineBanner({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 180,
      width: double.infinity,
      margin:
          const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(15),
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1446776811953-b23d57bd21aa",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding:
            const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(15),
          color: Colors.black38,
        ),
        child: const Align(
          alignment:
              Alignment.bottomLeft,
          child: Text(
            "Headline Space News",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}