import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_instgram/pages/user.dart';
import 'package:ionicons/ionicons.dart';
import '../widgets/custom_text.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController controller = TextEditingController();

  Map info = {};

  bool isLoading = false;

  //get Method
  Future<void> getInfo(String username) async{
    setState(() {
      isLoading = true;
    });
    final uri = "https://instagram-social-api.p.rapidapi.com/v1/info?username_or_id_or_url=$username";
    final url = Uri.parse(uri);

    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'e670d84d7fmsh10c4451c5e7c59cp1d3c4ejsnac633b9745dd',
        'x-rapidapi-host': 'instagram-social-api.p.rapidapi.com'
      },
    );

    final json = jsonDecode(response.body) as Map;
    final result = json['data'];

    setState(() {
      info = result;
      isLoading = false;
    });

    if(response.statusCode == 200){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Success")));
      navigatorUserPage(info);

    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wasted !")));
    }
  }

  //navigate to user screen
  void navigatorUserPage(Map info){
    final route = MaterialPageRoute(builder: (context) => User(info: info),);
    Navigator.push(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 200,),
            Center(child: Icon(Ionicons.logo_instagram,size: 100,color: Colors.pinkAccent,)),
            SizedBox(height: 40,),
            CustomText(
              text: "Enter UserName :",
              fontSize: 25,
            ),
            SizedBox(height: 40,),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "userName",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white
                ),
                onPressed: isLoading? null : () {
                  if(controller.text.isEmpty || controller.text == ""){
                    return ;
                  }else{
                    getInfo(controller.text);
                  }
                },
                child: Center(
                  child: isLoading? CupertinoActivityIndicator(color: Colors.black,) :CustomText(
                    text: "Enter",
                    color: Colors.black,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
