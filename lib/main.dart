import 'package:flutter/material.dart';

void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Hello World',
        home: Home()
    );
  }
}
class Home extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text('Home Page',style: TextStyle(
          color: Colors.white,
        ),),
        leading: Icon(Icons.home_filled,color: Colors.white,),
        actions: [
          IconButton(onPressed: (){
            // ScaffoldMessenger.of(context).showSnackBar(
            //    SnackBar(
            //        content: Text('money has been transfered'),
            //      backgroundColor:Colors.green,
            //      duration: Duration(seconds: 1),
            // ),
            // );
            showDialog(context: context, builder: (context){
              return AlertDialog(
                title: Text('Send Mony'),
                content: Text('Are you sure you went sent mony?'),
                
              );
              
            });
          },icon: Icon(Icons.add)),
    ]
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
              )
        ),
              onPressed: (){},
              child: Text('Get Started')
          ),
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: Colors.green,
                textStyle: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold

                )
              ),

                onPressed: (){},
                child: Text('Text Button')),
            IconButton(onPressed: (){
              print('icon button is click');
            },
                icon: Icon(Icons.add ,color: Colors.orange,)),
            
            GestureDetector(
              onTap: (){
                print('On tab detacktor');
              },
                onDoubleTap: (){
                print('On bouble tab decktor');
                },
                onLongPress: (){
                print('On Long press detackted');
                },
              child: Column(
              children: [
                Text('kjdtehewjrker'),
                Row(
                  children: [
                    Icon(Icons.add),
                    Text('This is text')
                  ],
                )
              ],
            )
            ),

            InkWell(
              splashColor: Colors.orange,
                radius: 20,
                borderRadius: BorderRadius.circular(100),
                onTap: (){
                  print('On tab detacktor');
                },
                onDoubleTap: (){
                  print('On bouble tab decktor');
                },
                onLongPress: (){
                  print('On Long press detackted');
                },
                child: Column(
                  children: [
                    Text('kjdtehewjrker'),
                    Row(
                      children: [
                        Icon(Icons.add),
                        Text('This is text')
                      ],
                    )
                  ],
                )
            ),
            Padding(
              padding: EdgeInsets.all(20),

            child: TextField(
              style: TextStyle(fontSize: 25,color: Colors.blue),
              decoration: InputDecoration(
                hintText: ('Enter your email'),
                hintStyle: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700
                ),
                labelText: 'Email',
                labelStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(width: 4,color: Colors.orange)
                ),
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.add),
                prefixIconColor: Colors.orange,
                
                suffixIcon: Icon(Icons.remove_red_eye),
                suffixIconColor: Colors.red

              ),
            )
            ),
          ],
          
        ),
      ),
    );  // <- Add semicolon here
  }

}