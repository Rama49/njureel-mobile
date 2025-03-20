import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';

class Video1 extends StatelessWidget {
  const Video1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Default behavior
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: ClipOval(
                child: Image.asset(
              Assets.image.callVideo.path,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            )),
          ),
          Text("Dr Samb"),
          Text("00:08"),
       ],
      ),
          bottomNavigationBar: Container(
            
            decoration: BoxDecoration(
                color: Colors.blue, borderRadius: BorderRadius.circular(10)),
         
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    onPressed: () {},
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.mic_off, color: Colors.blue),
                  ),
                  FloatingActionButton(
                    onPressed: () {},
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.call_end, color: Colors.blue),
                  ),
                  FloatingActionButton(
                    onPressed: () {},
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.videocam, color: Colors.blue),
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(builder: (context) => const Video1()),
                      );
                    },
                    backgroundColor: Colors.red,
                    child: const Icon(Icons.call, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
       
    );
  }
}
