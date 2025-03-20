
import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';

class ChatDetail extends StatelessWidget {
  const ChatDetail({super.key});

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding:
            const EdgeInsets.only(left: 20, right: 20, top: 50, bottom: 15),
        child: Column(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back),),
              ClipOval(
                child: Image.asset(Assets.image.person.path),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dr Diagne', style: TextStyle(fontSize: screenWidth*0.05, fontWeight: FontWeight.bold),),
                  const Text('Medicine Specialist'),
                ],
              ),
              Container(
                  color: const Color.fromARGB(255, 208, 229, 245),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: const Icon(Icons.phone, color: Colors.blue),
                  )),
              Container(
                  color: const Color.fromARGB(255, 208, 229, 245),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: const Icon(Icons.video_call, color: Colors.blue),
                  )),
            ],
          ),
          SizedBox(height: 50),
Align(
  alignment: Alignment(1, 2),
  child: Card(
    color:  const Color.fromARGB(255, 193, 191, 191),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text("Hello what can i do for you?"),
    ),
  ),
) ,
          SizedBox(height: 20),

Align(
  alignment: Alignment(-1, -1),
  child: Card(
    color: const Color.fromARGB(255, 171, 211, 244),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text("Good morning Doctor. I don't feel good"),
    ),
  ),
) ,
          SizedBox(height: 20),

const Align(
  alignment: Alignment(1, 2),
  child: Card(color: 
Color.fromARGB(255, 193, 191, 191),
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Text("Come and sit here."),
    ),
  ),
) ,
          SizedBox(height: 20),

Align(
  alignment: Alignment(-1, -1),
  child: Card(
    color: const Color.fromARGB(255, 171, 211, 244),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text("come and sit here."),
    ),
  ),
) ,

        
        ]),
      ),
      bottomNavigationBar:   Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.file_download),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(hintText: 'Entrez un message...'),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: (){},
                ),
                 IconButton(
                  icon: Icon(Icons.audio_file),
                  onPressed: (){},
                ),
              ],
            ),
          ),

    );
  }
}

class _sendMessage {
}

class _controller {
}
