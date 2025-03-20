import 'package:flutter/material.dart';
import 'package:njureel/feature/chatDetail/ChatDetail.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const EnteteReutilisable(
                  icon: Icon(Icons.arrow_back),
                  texte: 'Chat',
                  params: Icon(Icons.settings),
                  option1: 'option1',
                  option2: 'option2',
                  option3: 'option3',
                  option4: 'option4',),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 0, vertical: 8.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher...',
                    hintStyle: TextStyle(color: Colors.grey.shade600),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24.0),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey.shade600,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.mic,
                        color: Colors.grey.shade600,
                      ),
                      onPressed: () {
                      },
                    ),
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person1.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person2.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person3.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person4.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ClipOval(
                              child: Column(
                            children: [
                              Image.asset(
                                Assets.image.person.path,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                              const Text('Diagne'),
                            ],
                          ),),
                          Positioned(
                            right: -0.2,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 15),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  GestureDetector(
                    onTap: () {
              Navigator.push(
                context,
                // ignore: inference_failure_on_instance_creation
                MaterialPageRoute(builder: (context) => const ChatDetail()),
              );
            },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Thea Horton',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.06,),
                        ),
                        Text(
                          'Hi, Theal how are you doing',
                          style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                  const Text('14:32'),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person1.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              )
           ,
                       const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person2.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              )
           ,
                       const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person3.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              ),
                          const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person4.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              ),
                          const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              ),
                          const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Assets.image.person1.path,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Thea Horton',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.06,),
                      ),
                      Text(
                        'Hi, Theal how are you doing',
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.blue),
                      ),
                    ],
                  ),
                  const Text('14:32'),
                ],
              )
           
           
           
           
            ],
          ),
        ),
      ),
    );
  }
}
