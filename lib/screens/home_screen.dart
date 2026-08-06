import 'package:assignment_5/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Constant.background,
      body:Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Container(
              width: 200,
              height: 200,
              decoration:BoxDecoration(
                shape: BoxShape.circle,
                border:Border.all(color:Color(0xff736d54),width: 3),
                image:DecorationImage(image: AssetImage("assets/test.jpeg"), fit: BoxFit.fill),),
            ),
            Text("Shrouk Hani",style: GoogleFonts.aboreto(fontSize: 40 , color:Color(0xffE3E4E8),fontWeight:FontWeight.bold)),
            Text("Flutter Developer",style: GoogleFonts.roboto(fontSize: 20 , color:Color(0xff736d54),)),
            SizedBox(
              width: 200,
              child: Row(
                children: [
                  Expanded(child: Divider(color: Color(0xff736d54), height: 60,)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Color(0xff736d54),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xff736d54))),
                ],
              ),
            ),
            Card(
              color: Color(0xff1f1e23),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xff736d54),
                        child: CircleAvatar(
                          radius: 27,
                          backgroundColor: Color(0xff1f1e23),
                          child: Icon(Icons.phone,color: Color(0xff736d54),size: 30,),
                        ),
                      ),
                    ),
                        Column(
                          children: [
                            Text("01098765431",style: GoogleFonts.roboto(fontSize: 20,color:Color(0xff909195),fontWeight: FontWeight.bold ),),
                            Text("Mobile",style: GoogleFonts.roboto(fontSize: 10,color: Color(0xff55565c)),)
                          ],
                        ),
                  ],
                ),
              ),
            ),
            Card(
              color: Color(0xff1f1e23),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xff736d54),
                        child: CircleAvatar(
                          radius: 27,
                          backgroundColor: Color(0xff1f1e23),
                          child: Icon(Icons.email,color: Color(0xff736d54),size: 30,),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text("shrouk@gmail.com",style: GoogleFonts.roboto(fontSize: 20,color:Color(0xff909195),fontWeight: FontWeight.bold ),),
                        Text("Email",style: GoogleFonts.roboto(fontSize: 10,color: Color(0xff55565c)),)
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Color(0xff1f1e23),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xff736d54),
                        child: CircleAvatar(
                          radius: 27,
                          backgroundColor: Color(0xff1f1e23),
                          child: Icon(Icons.location_on,color: Color(0xff736d54),size: 30,),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text("Cairo , Egypt ",style: GoogleFonts.roboto(fontSize: 20,color:Color(0xff909195),fontWeight: FontWeight.bold ),),
                        Text("location",style: GoogleFonts.roboto(fontSize: 10,color: Color(0xff55565c)),)
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xff736d54),
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: Color(0xff1f1e23),
                      child: FaIcon(FontAwesomeIcons.github,color: Color(0xff736d54),size: 30,),
                    ),
                  ),
                  SizedBox(height: 30,width: 20,),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xff736d54),
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: Color(0xff1f1e23),
                      child: FaIcon(FontAwesomeIcons.linkedinIn,color: Color(0xff736d54),size: 30,),
                    ),
                  ),
                  SizedBox(height: 30,width: 20,),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xff736d54),
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: Color(0xff1f1e23),
                      child: FaIcon(FontAwesomeIcons.xTwitter,color: Color(0xff736d54),size: 30,),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      )

    );
  }
}
