import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [Container(
                  height: MediaQuery.sizeOf(context).height * 0.2,
                  width: MediaQuery.sizeOf(context).width * 0.95,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(65),
                    ),
                    gradient: LinearGradient(colors: [
                      Color(0xFFC1222C),
                      Colors.red,
                    ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                Positioned(
                  top: 120,
                    child: CircleAvatar(
                      radius: 50,
                      child: CircleAvatar(
                        radius: 45,
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                            ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                  child: Image.network("https://as2.ftcdn.net/v2/jpg/03/83/25/83/1000_F_383258331_D8imaEMl8Q3lf7EKU2Pi78Cn0R7KkW9o.jpg",
                                  fit: BoxFit.cover,)))),
                    ))
                ],
              ),
            ),
            SizedBox(height: 50),
            //Information Section
            Text(
              "Olivera Green",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            Text(
              "Fashion Designer",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 8,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column_detail(title: "Projects",count: "27"),
                Column_detail(title: "Following",count: "227"),
                Column_detail(title: "Followers",count: "427"),
              ],
            ),
            SizedBox(height: 8,),
            Divider(
              color: Color(0xFFC1222C),
              thickness: 3,
              indent: 30,
              endIndent: 30,
            ),
            SizedBox(height: 8),
        //Social Link Row
            Text(
              "I chose fashion designing because I love designing and solving visual problems using UI/UX design principles",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54),
            ),

            SizedBox(height: 8,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {},
                    icon: Image.asset("assets/icons/instagram.png")),
                IconButton(
                    onPressed: () {},
                    icon: Image.asset("assets/icons/twitter.png")),
                IconButton(
                    onPressed: () {},
                    icon: Image.asset("assets/icons/facebook.png")),
              ],
            ),

            SizedBox(height: 8,),
        //Button
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFC1222C),
                    foregroundColor: Colors.white,
                    minimumSize:
                    Size(MediaQuery.sizeOf(context).width * 0.75, 50)),
                onPressed: () {},
                child: Text("View Profile")),

        //Skills Section
          SizedBox(height: 8,),
            heading_app(title: "Skills"),

            SizedBox(height: 8,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  container_skills(image: "assets/images/skills_img1.png"),
                  container_skills(image: "assets/images/skills_img2.png"),
                  container_skills(image: "assets/images/skills_img3.png"),
                  container_skills(image: "assets/images/skills_img4.png"),
                ],
              ),
            ),
            heading_app(title: "Projects"),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  project_images(image: "assets/images/project1.png"),
                  project_images(image: "assets/images/project2.png"),
                  project_images(image: "assets/images/project3.png"),
                  project_images(image: "assets/images/project4.png"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class project_images extends StatelessWidget {
  const project_images({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).width/1.5,
      width: MediaQuery.sizeOf(context).width/1.7,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),

      child: Column(
        children: [
          Image.asset(image),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Project Title", style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87
              ),),
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.pinkAccent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(Icons.arrow_forward, color: Colors.white60,),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class heading_app extends StatelessWidget {
  const heading_app({super.key,required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 16),
      child: Row(
        children: [
          Text(title, style: TextStyle(fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87),),
        ],
      ),
    );
  }
}

class container_skills extends StatelessWidget {
  const container_skills({super.key,required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      height: 120,
      width: MediaQuery.sizeOf(context).width/1.5,
      decoration: BoxDecoration(
        color: Colors.pink.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Image.asset(image),
    );
  }
}



class Column_detail extends StatelessWidget {
  const Column_detail({super.key,required this.title, required this.count});
  final String title;
  final String count;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black54),),
        Text(count, style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87),),
      ],
    );
  }
}
