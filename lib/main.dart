import "package:flutter/material.dart";

void main() {
  runApp(MaterialApp(home: Mainpage()));
}

class Mainpage extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blueAccent,
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(
                color: Colors.white,
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Gamepage()),
                  );
                },
                child: Text("START"),
              ),
            ),
          ),
          Container(
            color: Colors.redAccent,
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(
                color: Colors.white,
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Gamepage()),
                  );
                },
                child: Text("START"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Gamepage extends StatefulWidget {
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  double bluecardheight = 0;
  double redcardheight = 0;
  int playerAScore = 0;
  int playerBScore = 0;
  bool initialized = false;
  Widget build(BuildContext context) {
    if (initialized == false) {
      bluecardheight = MediaQuery.of(context).size.height / 2;
      redcardheight = MediaQuery.of(context).size.height / 2;
      initialized = true;
    }

    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            onPressed: () {
              setState(() {
                bluecardheight = bluecardheight + 30;
                redcardheight = redcardheight - 30;
                playerBScore = playerBScore + 5;
              });
              double maxHeight = MediaQuery.of(context).size.height - 60;
              if (bluecardheight > maxHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Resultpage(playerBScore, "B"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.blueAccent,
              height: bluecardheight,
              width: double.infinity,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),

                      "Player B",
                    ),
                  ),
                  Text(
                    playerBScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          MaterialButton(
            onPressed: () {
              setState(() {
                redcardheight = redcardheight + 30;
                bluecardheight = bluecardheight - 30;
                playerAScore = playerAScore + 5;
              });
              double screenHeight = MediaQuery.of(context).size.height;
              double maxHeight = MediaQuery.of(context).size.height - 60;
              if (redcardheight > maxHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Resultpage(playerAScore, "A"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.redAccent,
              height: redcardheight,
              width: double.infinity,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),

                      "Player A",
                    ),
                  ),
                  Text(
                    playerAScore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Resultpage extends StatelessWidget {
  int score = 0;
  String player = "";
  Resultpage(this.score, this.player);
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "A" ? Colors.redAccent : Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              score.toString(),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            Text(
              player == "A" ? "Player A won" : "Player B Won",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white,
              child: Text("Restart Game"),
            ),
          ],
        ),
      ),
    );
  }
}
