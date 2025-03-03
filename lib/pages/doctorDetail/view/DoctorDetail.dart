import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/reutilisable/ButtonNavigation/ButtonNavigation.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class DoctorDetail extends StatelessWidget {
  const DoctorDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back)),
                Image.asset(Assets.image.Stroke.path)
              ],
            ),
          ),
          Card(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    color: const Color.fromARGB(255, 240, 235, 235),
                    child: Image.asset(Assets.image.doctor1.path)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                        text: "doctorName",
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                    SizedBox(height: 5),
                    const CustomText(
                      text: "Neurologue",
                      fontSize: 20,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "General hospital",
                      style: TextStyle(fontSize: 20),
                    )
                  ],
                )
              ],
            ),
          ),
          Row(
            children: [
              Card(child: Image.asset(Assets.image.call.path, width: 50)),
              Card(child: Image.asset(Assets.image.camera.path, width: 50)),
              Card(child: Image.asset(Assets.image.massege.path, width: 50)),
              Card(child: Image.asset(Assets.image.etoileR.path, width: 50)),
              Card(
                  child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    Text('4.5'),
                    Text('data'),
                  ],
                ),
              )),
            ],
          ),
          Card(
              color: Colors.white,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const Text(
                          "Fees",
                          style: TextStyle(fontSize: 20),
                        ),
                        Text('10.00',
                            style: TextStyle(fontSize: 20, color: Colors.blue))
                      ],
                    ),
                    Column(
                      children: [
                        Text("Available time", style: TextStyle(fontSize: 20)),
                        Text("09:00AM-10:PM", style: TextStyle(fontSize: 20))
                      ],
                    )
                  ],
                ),
              )),
          Buttonnavigation(leftText: "Review", rightText: "Voir Plus"),
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                  
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      child: Row(children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(Assets.image.person.path),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Mosarraf hossain",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "1 day ago",
                                        style: TextStyle(fontSize: 15),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Dr.Muhammad is really a nice Doctor.",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "He is very carefull & responsible.",
                                style: TextStyle(fontSize: 18),
                              )
                            ]),
                      ]),
                    ),
                  ),
                
                ],
              )),
              ButtonReutilisable(text: "prendre rendez-vous",  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const DoctorDetail()),
                                    );
                                  },)
        ]),
      ),
    ));
  }
}
