import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class monAnCard extends StatelessWidget{
  final Map<String, dynamic> monAn;
  monAnCard({required this.monAn, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            child: CachedNetworkImage(
              imageUrl: monAn['anhUrl'],
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 180,
                color: Colors.grey[200],
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (ctx,err,stack) => Container(
                  height: 180, color: Colors.grey[300],
                  child: Center(child: Icon(Icons.broken_image))
              ),
            ) ,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(monAn['ten'],
                    style: Theme.of(context).textTheme.titleLarge
                ),
                SizedBox(height: 5),
                Text(monAn['moTa'],
                    style: Theme.of(context).textTheme.bodyMedium
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Mien phi', style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold)),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      decoration: BoxDecoration(
                          color: (monAn['soLuongCon'] > 0 ) ? Colors.green[100]: Colors.red[100],
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Text(
                        monAn['soLuongCon'] > 0 ? "Con ${monAn['soLuongCon']} suat" : "Het hang", style: TextStyle(color: (monAn['soLuongCon'] > 0) ? Colors.green : Colors.red, fontWeight: FontWeight.bold),),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}