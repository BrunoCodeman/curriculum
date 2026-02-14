import 'package:curriculum/constants.dart';
import 'package:curriculum/pages/curriculum_page.dart';
import 'package:curriculum/pages/mobile_curriculum_page.dart';
import 'package:flutter/material.dart';
import 'helpers.dart';
import 'models/curriculum.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var curriculum = curriculums['🇬🇧']!;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final constrainedWidth = calculateConstrainedWidth(screenWidth);
    final margin = screenWidth - constrainedWidth;
    return MaterialApp(
      title: 'Curriculum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: Stack(children: [
          screenWidth <= 500
              ? MobileCurriculumPage(
                  curriculum: curriculum,
                )
              : Padding(
                  padding: EdgeInsets.only(left: margin, right: margin),
                  child: CurriculumPage(curriculum: curriculum),
                ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              DropdownMenu<String>(
                width: 45,
                initialSelection: '🇬🇧',
                textStyle: const TextStyle(fontFamily: "Noto"),
                menuStyle: const MenuStyle(
                    backgroundColor: WidgetStateColor.transparent),
                dropdownMenuEntries: _buildDropdownMenuEntries(),
                onSelected: (value) {
                  if (value != null) {
                    setState(() {
                      curriculum = curriculums[value]!;
                    });
                  } else {
                    print('no value');
                  }
                },
              ),
            ],
          )
        ]),
      ),
    );
  }

  List<DropdownMenuEntry<String>> _buildDropdownMenuEntries() {
    const flags = ["🇧🇷", "🇬🇧", '🇫🇷', '🇪🇸'];
    return flags
        .map((e) => DropdownMenuEntry(
            value: e,
            label: e,
            labelWidget: Text(
              e,
              style: const TextStyle(fontFamily: "Noto"),
            )))
        .toList();
  }
}
