import 'package:flutter/material.dart';
import 'package:flutter_wisata_candi_2627_51/models/candi.dart';
import 'package:flutter_wisata_candi_2627_51/screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  //todo 1
  final Candi candi;
  
  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(candi: candi),)
        );
      },
      child: Card(
        //todo 2
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
        margin: const EdgeInsets.all(4),
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //todo 3
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5.0),
                child: Image.asset(
                  candi.imageAsset,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            //todo 4
            Padding(
              padding: const EdgeInsets.only(left:16,top: 8),
              child: Text(
              candi.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            //todo 5
            Text(
              candi.type,
              style: const TextStyle(fontSize: 14),
            )
          ],
        ),
      ),
    );
  }
}