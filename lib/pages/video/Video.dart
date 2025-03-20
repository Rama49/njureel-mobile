import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/pages/video1/Video1.dart';

class Video extends StatelessWidget {
  const Video({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 800,
            child: Positioned.fill(
              child: Image.asset(
                Assets.image.callVideo.path,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: const EdgeInsets.all(16.0),
              width: 120,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: Colors.white, width: 2),
                image: DecorationImage(
                  image: AssetImage(Assets.image.callVideo1.path),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 9,
            right: 9,
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.blue, 
                  borderRadius: BorderRadius.circular(10)),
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
                      onPressed: () {  Navigator
                                                                        .push(
                                                                      context,
                                                                      // ignore: inference_failure_on_instance_creation, lines_longer_than_80_chars
                                                                      MaterialPageRoute(
                                                                          // ignore: lines_longer_than_80_chars
                                                                          builder: (context) =>
                                                                              // ignore: lines_longer_than_80_chars
                                                                              const Video1(),),
                                                                    );},
                      backgroundColor: Colors.red,
                      child: const Icon(Icons.call, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
