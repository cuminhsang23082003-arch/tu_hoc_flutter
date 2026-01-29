import 'package:flutter/material.dart';

class khoMauSac extends InheritedWidget{
  final Color mauChuDao;
  khoMauSac({
    Key? key,
    required this.mauChuDao,
    required Widget child,
  }) : super(key: key, child: child);

  static khoMauSac? of (BuildContext context){
    return context.dependOnInheritedWidgetOfExactType<khoMauSac>();
  }

  @override
  bool updateShouldNotify(khoMauSac oldWidget) {
    return oldWidget.mauChuDao != mauChuDao;
  }

}

void main(){
  runApp(myApp());
}
class myApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return khoMauSac(
        mauChuDao: Colors.purple,
        child: MaterialApp(
          home: manHinhChinh(),
        ));
  }
}

class manHinhChinh extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final colorData = khoMauSac.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Inherited Widget"),
        backgroundColor: colorData?.mauChuDao,
      ),
      body: Center(
        child: Container(
          width: 100,
          height: 100,
          color: colorData?.mauChuDao,
          child: Center(child: Text("Hop mau")),
        ),
      ),
    );
  }

}