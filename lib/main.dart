import 'dart:convert';
import 'widgets/mon_an_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main(){
  runApp(tuThien());
}

class tuThien extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
          primary: Colors.green
        ),
        fontFamily: 'Pacifico',
        textTheme: TextTheme(
          titleLarge: TextStyle(fontFamily: 'Pacifico', fontSize: 24, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black87),
        ),
          appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      )
      ),
      home: trangChu(),
    );
  }

}
class trangChu extends StatelessWidget{
  Future<List<dynamic>> docFileMenu() async {
    await Future.delayed(Duration(seconds: 1));
    final String response = await rootBundle.loadString('assets/data/menu.json');
    final data = await json.decode(response);
    return data;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bua an yeu thuong")),
      backgroundColor: Colors.grey[100],
      body: FutureBuilder<List<dynamic>>(
        future: docFileMenu(),
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text("Dang tai thuc don...", style: TextStyle(color: Colors.grey))
                ],
              ),
            );
          }
          if(snapshot.hasError){
            return Text("Loi roi: ${snapshot.error}",style: TextStyle(color: Colors.red),
            );
          }
          if(snapshot.hasData){
            List<dynamic> danhSachMon = snapshot.data!;
            return ListView.builder(
              itemCount: danhSachMon.length,
                itemBuilder: (context, index){
                return monAnCard(monAn: danhSachMon[index]);
                });
          }
          return Container();
        },
      ),
    );
  }
}