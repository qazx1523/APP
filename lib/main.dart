import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final player = AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final tabs = [
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  int previousIndex = 0;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("自傳app"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        selectedFontSize: 18,
        unselectedFontSize: 14,
        iconSize: 30,
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: currentIndex == 0
                ? Image.asset(
              'assets/a1.png',
              width: 40,
              height: 40,
            )
                : Image.asset(
              'assets/a11.png',
              width: 30,
              height: 30,
            ),
            label: "自我介紹",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 1
                ? Image.asset(
              'assets/a2.png',
              width: 40,
              height: 40,
            )
                : Image.asset(
              'assets/a21.png',
              width: 30,
              height: 30,
            ),
            label: "學習歷程",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 2
                ? Image.asset(
              'assets/a3.jpg',
              width: 40,
              height: 40,
            )
                : Image.asset(
              'assets/a31.jpg',
              width: 30,
              height: 30,
            ),
            label: "學習計畫",
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 3
                ? Image.asset(
              'assets/a4.png',
              width: 40,
              height: 40,
            )
                : Image.asset(
              'assets/a41.png',
              width: 30,
              height: 30,
            ),
            label: "專業方向",
          ),
        ],
        onTap: (index) {
          setState(() {
            previousIndex=currentIndex;
            currentIndex=index;
          });
        },
      ),
    );
  }
}

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  String s1 =
      "我叫陳勁綸，來自國立高雄科技大學資訊工程系三年級生，平時喜歡聽音樂、看電影等休閒活動。未來希望能夠在資訊科技領域有所發展，成為一名優秀的軟體工程師。";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 15),
          // 自傳部分
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.blueGrey, offset: Offset(6, 6)),
              ],
            ),
            child: Text(
              s1,
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(height: 15),
          Container(
            color: Colors.redAccent,
            child: Image.asset('assets/cat1.jpg'),
            width: 200,
            height: 200,
          ),
          SizedBox(height: 25),
        ],
      ),
    );
  }
}

class Screen2 extends StatelessWidget {
  Screen2({super.key});
  String s2 = "曾經就讀台南高工資訊科，雖在專業領域並無特殊表現，但統測也考了64級分進入高科大。";
  @override
  Widget build(BuildContext context) {
    Padding(padding: EdgeInsets.only(bottom: 15));
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.blueGrey, offset: Offset(6, 6)),
        ],
      ),
      child: Text(
        s2,
        style: TextStyle(
          fontSize: 20,
        ),
      ),
    );
  }
}

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.blueGrey, offset: Offset(6, 6)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "我的學習計畫",
                style: TextStyle(
                  fontSize: 24,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: 180,
                child: ListView(
                  children: [
                    Text(
                      "1. 學好日文",
                      style: TextStyle(
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "2. 各類程式語言",
                      style: TextStyle(
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "3. 學習安駕",
                      style: TextStyle(
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "4. 人際關係",
                      style: TextStyle(
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class Screen4 extends StatelessWidget {
  Screen4({super.key});
  String s4 = "我的專業方向是成為一名全端開發工程師，能夠同時掌握前端和後端技術，並具備良好的系統設計能力，以應對多變的市場需求。";
  @override
  Widget build(BuildContext context) {
    SizedBox(height: 15);
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.blueGrey, offset: Offset(6, 6)),
        ],
      ),
      child: Text(
        s4,
        style: TextStyle(
          fontSize: 20,
        ),
      ),
    );
  }
}
