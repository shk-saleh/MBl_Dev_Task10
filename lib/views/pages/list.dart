import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: 600,
            child: Card(
              elevation: 3.0,
              color: Colors.teal,
              margin: EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10,
                children: [
                  Text("Order the food you love!", style: TextStyle(fontSize: 30, color: Colors.white)),
                  Text("Pick your item and your rider will take that.", style: TextStyle(fontSize: 16, color: Colors.white))
                ],
              ),
            ),
          ),
          SizedBox(width: 20,height: 20),
          ListTile(
            leading: Icon(Icons.food_bank, color: Colors.red,),
            title: Text("Chicken tikka"),
            subtitle: Text("Full Karahi @ 1200 RS"),
            trailing: Icon(Icons.bookmark_border),
          ),
          SizedBox(width: 10,height: 10),
          ListTile(
            leading: Icon(Icons.food_bank, color: Colors.red,),
            title: Text("Chicken Biryani"),
            subtitle: Text("Full Baryani @ 900 RS"),
            trailing: Icon(Icons.bookmark_border),
          ),
          SizedBox(width: 10,height: 10),
          ListTile(
            leading: Icon(Icons.food_bank, color: Colors.red,),
            title: Text("Beaf Pulao"),
            subtitle: Text("Pulao @ 1500 RS"),
            trailing: Icon(Icons.bookmark_border),
          )
        ],
      ),
    );
  }
}
