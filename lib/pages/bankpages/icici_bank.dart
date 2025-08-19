import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class IciciBank extends StatelessWidget {
  const IciciBank({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('icici'),),
      body:  Column(
        children: [
          SizedBox(height: 16,),
          Card(
            elevation: 2,
            margin: EdgeInsets.all(9),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ListTile(
                leading: Icon(CupertinoIcons.phone),
                title: Text('Balance Check'),
                subtitle: Text('180041959559'),
                trailing: Icon(Icons.share_outlined),
              ),
            ),
          ),
          SizedBox(height: 16,),
           Card(
            elevation: 2,
            margin: EdgeInsets.all(9),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ListTile(
                leading: Icon(CupertinoIcons.phone),
                title: Text('Mini StateMent'),
                subtitle: Text('180041969699'),
                trailing: Icon(Icons.share_outlined),
              ),
            ),
          ),
          SizedBox(height: 16,),
           Card(
            elevation: 2,
            margin: EdgeInsets.all(9),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ListTile(
                leading: Icon(CupertinoIcons.phone),
                title: Text('Customer Care'),
                subtitle: Text('1860419555'),
                trailing: Icon(Icons.share_outlined),
              ),
            ),
          ),
          SizedBox(height: 35,),
          Image.asset('assets/Images/loan-approval 1.png')
        ],
      ),
    );
  }
}