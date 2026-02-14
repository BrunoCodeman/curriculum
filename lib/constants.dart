import 'package:curriculum/helpers.dart';
import 'package:curriculum/models/curriculum.dart';
import 'package:curriculum/models/job_experience.dart';
import 'package:curriculum/models/personal_data.dart';

const double largeScreenPercentage = 0.9;
const double maxWidth = 1000;
const desktopThreshold = 700;
const double drawerWidth = 375.0;

const fullName = 'Bruno de Oliva Bemfica';

const languageSkills = <String, double>{
  '🇬🇧': 4.5,
  '🇧🇷': 5,
  '🇪🇸': 4.5,
  '🇫🇷': 4,
};

const curriculumMessages = {
  '🇬🇧': {
    CurriculumMessageType.labelJobExperiencesList: 'Projects',
    CurriculumMessageType.textFieldJobExperiencList: 'Search by keyword'
  },
  '🇧🇷': {
    CurriculumMessageType.labelJobExperiencesList: 'Projetos',
    CurriculumMessageType.textFieldJobExperiencList: 'Busca por palavra chave'
  },
  '🇪🇸': {
    CurriculumMessageType.labelJobExperiencesList: 'Projectos',
    CurriculumMessageType.textFieldJobExperiencList: 'Búsqueda palabra llave'
  },
  '🇫🇷': {
    CurriculumMessageType.labelJobExperiencesList: 'Projets',
    CurriculumMessageType.textFieldJobExperiencList: 'Recherche mot-clé'
  },
};

Map<String, Curriculum> curriculums = {
  '🇬🇧': Curriculum(
      experiences: [
        JobExperience(
            companyLogoUrl: "images/google.png",
            companyName: "Google",
            jobTitle: 'Tech Lead',
            description: "Some Cool Description",
            startDate: DateTime.now(),
            endDate: DateTime.now(),
            skills: []),
        JobExperience(
            companyLogoUrl: "images/udemy.png",
            companyName: "Udemy",
            jobTitle: 'Senior Software Engineer',
            description: "Some description of my work",
            startDate: DateTime.now(),
            endDate: DateTime.now(),
            skills: []),
      ],
      lectures: [],
      languages: [],
      personalData: const PersonalData(
          backgroundImage: 'assets/images/london.jpg',
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Senior Software Engineer",
          graduation: "Graduated in System analysis and Development (2011)"),
      intro:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."),
  '🇧🇷': Curriculum(
      experiences: [
        JobExperience(
            companyLogoUrl: "images/google.png",
            companyName: "Google",
            jobTitle: 'Tech Lead',
            description: "Uma descrição Legal",
            startDate: DateTime.now(),
            endDate: DateTime.now(),
            skills: []),
        JobExperience(
            companyLogoUrl: "images/udemy.png",
            companyName: "Udemy",
            jobTitle: 'Engenheiro de Software Sênior',
            description: "Descrição Senior",
            startDate: DateTime.now(),
            endDate: DateTime.now(),
            skills: []),
      ],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          backgroundImage: 'assets/images/poa.jpg',
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Engenheiro de Software Sênior",
          graduation:
              "Graduado em Análise e Desenvolvimento de Sistemas (2011)"),
      intro: ""),
  '🇪🇸': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          backgroundImage: 'assets/images/barcelona.jpg',
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Ingeniero de Software Senior",
          graduation:
              "Licenciado en análisis y desarrollo de sistemas. (2011)"),
      intro: ""),
  '🇫🇷': Curriculum(
      experiences: [],
      lectures: [],
      languages: [],
      personalData: PersonalData(
          backgroundImage: 'assets/images/paris.jpg',
          avatarUrl:
              'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM',
          fullName: fullName,
          title: "Ingénieur Logiciel Senior",
          graduation: "Diplômé en Analyse et Développement de Systèmes (2011)"),
      intro: ""),
};
