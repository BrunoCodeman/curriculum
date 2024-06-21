import 'package:curriculum/models/curriculum.dart';
import 'package:curriculum/models/personal_data.dart';

const double largeScreenPercentage = 0.9;
const double maxWidth = 1000;
const desktopThreshold = 700;
const double drawerWidth = 375.0;

enum SelectedLanguage {
  en,
  pt,
  es,
  fr,
} // it, ca }

const fullName = 'Bruno de Oliva Bemfica';

const Map<String, Curriculum> curriculums = {
  'en': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Senior Software Engineer",
          graduation: "Graduated in System analysis and Development (2011)"),
      intro: ""),
  'pt': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Engenheiro de Software Sênior",
          graduation:
              "Graduado em Análise e Desenvolvimento de Sistemas (2011)"),
      intro: ""),
  'es': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Ingeniero de Software Senior",
          graduation:
              "Licenciado en análisis y desarrollo de sistemas. (2011)"),
      intro: ""),
  'fr': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Ingénieur Logiciel Senior",
          graduation: "Diplômé en Analyse et Développement de Systèmes (2011)"),
      intro: ""),
};
