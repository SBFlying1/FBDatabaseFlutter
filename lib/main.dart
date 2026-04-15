import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  runApp(const TabBarDemo());
}

class TabBarDemo extends StatelessWidget {
  const TabBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xff1f1f1f),
            bottom: const TabBar(
              tabs: [
                Tab(
                  icon: Icon(Icons.person_outline, color: Colors.white),
                  child: Text('Players', textAlign: TextAlign.center, style: TextStyle(color: Colors.white))
                ),
                Tab(
                  icon: Icon(Icons.house_outlined, color: Colors.white),
                  child: Text('Clubs', textAlign: TextAlign.center, style: TextStyle(color: Colors.white))
                ),
                Tab(
                  icon: Icon(Icons.sports_soccer_outlined, color: Colors.white),
                  child: Text('Managers', textAlign: TextAlign.center, style: TextStyle(color: Colors.white))
                ),
              ],
            ),
            title: const Text('Football Database', style: TextStyle(color: Colors.white),),
          ),
          body: const TabBarView(
            children: [
              TableExampleApp(),
              TableExampleApp2(),
              TableExampleApp3(),
            ],
          ),
        ),
      ),
    );
  }
}

class TableExampleApp extends StatelessWidget {
 const TableExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff0f0f0f),
        body: Center(
          child: const Align(
            alignment: FractionalOffset(0.5, 0.2),
            child: TableExample()
          ),
        ),
      ),
    );
  }
}

class TableExample extends StatelessWidget {
  const TableExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(400),
        1: FixedColumnWidth(300),
        2: FixedColumnWidth(300),
        3: FixedColumnWidth(100),
        4: FixedColumnWidth(100),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff0f0f0f)),
          children: <Widget>[
            Text('Name', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Country', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Club', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Age', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Position', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('Tolu Arokodare', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Nigeria', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Wolverhampton Wanderers', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('25', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('ST', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('Harvey Barnes', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('England', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Newcastle United', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('28', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('LW', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('Antonee Robinson', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('United States', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Fulham', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('28', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('LB', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('David Raya', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Spain', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Arsenal', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('30', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('GK', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
      ],
    );
  }
}

class TableExampleApp2 extends StatelessWidget {
 const TableExampleApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff0f0f0f),
        body: Center(
          child: const Align(
            alignment: FractionalOffset(0.5, 0.2),
            child: TableExample2()
          ),
        ),
      ),
    );
  }
}

class TableExample2 extends StatelessWidget {
  const TableExample2({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(350),
        1: FixedColumnWidth(300),
        2: FixedColumnWidth(300),
        3: FixedColumnWidth(250),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff0f0f0f)),
          children: <Widget>[
            Text('Name', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Country', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('City', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Founding Year', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('Manchester City', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('England', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Manchester', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('1880', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('Chelsea', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('England', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('London', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('1905', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('Tottenham Hotspur', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('England', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('London', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('1882', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('Everton', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('England', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Liverpool', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('1878', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
      ],
    );
  }
}

class TableExampleApp3 extends StatelessWidget {
 const TableExampleApp3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff0f0f0f),
        body: Center(
          child: const Align(
            alignment: FractionalOffset(0.5, 0.2),
            child: TableExample3()
          ),
        ),
      ),
    );
  }
}

class TableExample3 extends StatelessWidget {
  const TableExample3({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      columnWidths: const <int, TableColumnWidth>{
        0: FixedColumnWidth(400),
        1: FixedColumnWidth(350),
        2: FixedColumnWidth(350),
        3: FixedColumnWidth(100),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff0f0f0f)),
          children: <Widget>[
            Text('Name', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Country', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Club', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Age', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('Pep Guardiola', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Spain', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Manchester City', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('55', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('Mikel Arteta', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Spain', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Arsenal', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('43', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff1f1f1f)),
          children: <Widget>[
            Text('David Moyes', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Scotland', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Everton', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('62', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
        TableRow(
          decoration: const BoxDecoration(color: Color(0xff2e2e2e)),
          children: <Widget>[
            Text('Nuno Espirito Santo', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('Portugal', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('West Ham United', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
            Text('52', textAlign: TextAlign.center, style: TextStyle(color: Colors.white),),
          ],
        ),
      ],
    );
  }
}