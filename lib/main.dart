import 'dart:ui';

import 'package:flutter/material.dart';

void main(){
  runApp(const MaterialApp(home: PostScreen()));
}

class PostScreen extends StatelessWidget{
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                child: Icon(Icons.person),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('travel world'),
                  Text('Бишкек, Кыргызыстан'),
                ],
              ),
              Spacer(),
              Icon(Icons.more_horiz),
            ],
          ),),
          Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4AH_dB3zLskCsB5qnwNRY8Q5JuvhHnhRf59uB6oHcHK30CpdlqufMHpo&s=10',
          width: double.infinity,
          height: 500,
          fit:  BoxFit.cover,
          ),
          Padding(padding: EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 12,),
              Icon(Icons.chat_bubble_outline),
              SizedBox(width: 12,),
              Icon(Icons.send),
              Spacer(),
              Icon(Icons.bookmark_border)
            ],
          ),),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Нравиться: 1245',
              style: TextStyle(fontWeight: FontWeight.bold,)
              ),
             SizedBox(height: 4,),
             Text.rich(
              TextSpan(children:[
                TextSpan(text: 'travel_world',
                style: TextStyle(fontWeight: FontWeight.bold),
                ),
              TextSpan(text: 'Красивые горы Кыргызстан')
              ],
              ),
             ),
             SizedBox(height: 4,),
             Text('Посмотреть все коментарии',
             style: TextStyle(color: Colors.grey),
             ),
             SizedBox(height: 4,),
             Text('2 часа назад',
             style: TextStyle(color: Colors.grey,fontSize: 12),
             )
            ],
          ),
          ),
        ],
      )
      ),
    );
  }
}