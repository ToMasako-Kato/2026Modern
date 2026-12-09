import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title : Text("ページ(2)")
      ),
      body : Center(
        child: TextButton(
          child: Text("最初のページに戻る"),
          // （1） 最初の画面に戻る
          onPressed: (){
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        ),
      )
    );
  }
}