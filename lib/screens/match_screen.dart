import 'package:assignment_5/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  @override
   static int teamA = 0 ;
   static int teamB = 0 ;
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Constant.bar,
        title: Row(
          children: [
            Icon(Icons.menu,color: Colors.white,size: 30,),
            SizedBox(width: 30,),
            Text("Basketball Points Counter" ,style: GoogleFonts.roboto(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
            SizedBox(width: 30,),
            Icon(Icons.sports_basketball,color: Color(0xffcb643e),size: 50,),
          ]
          ,),
      ),
      backgroundColor:Constant.matchBack ,
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Image.asset("assets/Team A.jpeg",width: 150,height: 150,),
                      Text("TEAM A",style: TextStyle(fontSize: 20,color:Color(0xff3a72b2) ),),
                      Text("$teamA",style: TextStyle(fontSize: 100, color:Colors.white ),),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamA = teamA + 1 ;
                        });
                      }, child:Text("+ 1 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xff2377d9),shape: BeveledRectangleBorder(),foregroundColor: Colors.white ) ,),
                      SizedBox(height: 10,),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamA = teamA + 2 ;
                        });
                      }, child:Text("+ 2 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xff398cda),shape: BeveledRectangleBorder(),foregroundColor: Colors.white )),
                      SizedBox(height: 10,),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamA = teamA + 3 ;
                        });
                      }, child:Text("+ 3 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xff334aba),shape: BeveledRectangleBorder(),foregroundColor: Colors.white )),
                    ],
                  ),
                ) ,
                SizedBox(width: 10,),
                Expanded(
                  child: SizedBox(height: 500,
                    child:  Stack(
                      alignment: Alignment.center,
                      children: [VerticalDivider(
                        thickness: 3,
                        color:Color(0xff3a3d4c) ,
                        indent: 10,
                      ),
                        CircleAvatar(radius: 25,backgroundColor: Constant.matchBack,child:Text("VS",style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold ),) ,),],
                    )

                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: Column(
                    children: [
                      Image.asset("assets/Team B.jpeg",width: 150,height: 150,),
                      Text("TEAM B",style: TextStyle(fontSize: 20,color:Color(0xff9e2424) ),),
                      Text("$teamB",style: TextStyle(fontSize: 100, color:Colors.white ),),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamB = teamB + 1 ;
                        });
                      }, child:Text("+ 1 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xffda3232),shape: BeveledRectangleBorder(),foregroundColor: Colors.white ) ,),
                      SizedBox(height: 10,),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamB = teamB + 2 ;
                        });
                      }, child:Text("+ 2 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xffe55729),shape: BeveledRectangleBorder(),foregroundColor: Colors.white )),
                      SizedBox(height: 10,),
                      ElevatedButton(onPressed:(){
                        setState(() {
                          teamB = teamB + 3 ;
                        });
                      }, child:Text("+ 3 point"),style:ElevatedButton.styleFrom(backgroundColor:Color(0xffae2424),shape: BeveledRectangleBorder(),foregroundColor: Colors.white )),
                    ],
                  ),
                ) ,
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: SizedBox(width:200 ,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff191e32),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextButton(onPressed:(){
                  setState(() {
                    teamA = 0 ;
                    teamB = 0 ;
                  });
                },style:TextButton.styleFrom(side: BorderSide(color: Colors.grey,width: 1.5),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8)))  ,child:Row(children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 50),
                      child: Icon(Icons.refresh,color: Colors.white,),
                    ),
                    Text("RESET",style: TextStyle(color: Colors.white,fontSize: 15),)
                  ],)),
              ),
            ),
          )

        ],
      ),

    );
  }
}

