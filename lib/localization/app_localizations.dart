import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('en'),
    Locale('am'),
    Locale('ti'),
    Locale('om'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  String text(String key) =>
      _translations[locale.languageCode]?[key] ??
      _translations['en']![key] ??
      key;

  String get library => text('library');
  String get scripture => text('scripture');
  String get studio => text('studio');
  String get calendar => text('calendar');
  String get language => text('language');
  String get welcome => text('welcome');
  String get welcomeDescription => text('welcomeDescription');
  String get exploreLibrary => text('exploreLibrary');
  String get exploreDescription => text('exploreDescription');
  String get catalogSoon => text('catalogSoon');
  String get yourListening => text('yourListening');
  String get yourListeningDescription => text('yourListeningDescription');
  String get syncFavorites => text('syncFavorites');
  String get syncUnavailable => text('syncUnavailable');
  String get rightsNotice => text('rightsNotice');
  String get scriptureTitle => text('scriptureTitle');
  String get scriptureMessage => text('scriptureMessage');
  String get studioTitle => text('studioTitle');
  String get studioDescription => text('studioDescription');
  String get tapToUpload => text('tapToUpload');
  String get promptLabel => text('promptLabel');
  String get promptHint => text('promptHint');
  String get lyricsLabel => text('lyricsLabel');
  String get lyricsHint => text('lyricsHint');
  String get kignitLabel => text('kignitLabel');
  String get assistiveAudioNotice => text('assistiveAudioNotice');
  String get convertAudio => text('convertAudio');
  String get audioPickerFailed => text('audioPickerFailed');
  String get selectAudioFirst => text('selectAudioFirst');
  String get addLyricsFirst => text('addLyricsFirst');
  String get backendNotConfigured => text('backendNotConfigured');
  String get backendInvalidResponse => text('backendInvalidResponse');
  String get conversionFailed => text('conversionFailed');
  String get calendarTitle => text('calendarTitle');
  String get fastingPeriods => text('fastingPeriods');
  String get feastDays => text('feastDays');
  String get calendarMethodNotice => text('calendarMethodNotice');

  String ethiopianYear(int year) =>
      text('ethiopianYear').replaceAll('{year}', '$year');

  String conversionQueued(String id) =>
      text('conversionQueued').replaceAll('{id}', id);

  String calendarEvent(String key) => text('event_$key');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
    (supported) => supported.languageCode == locale.languageCode,
  );

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AppLocalizations(locale));

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

const Map<String, Map<String, String>> _translations = {
  'en': {
    'library': 'Library',
    'scripture': 'Scripture',
    'studio': 'Studio',
    'calendar': 'Calendar',
    'language': 'Language',
    'welcome': 'Welcome',
    'welcomeDescription': 'A respectful space for Ethiopian Orthodox Tewahedo Zema, Mezmur, Qine, and spiritual learning.',
    'exploreLibrary': 'Explore the library',
    'exploreDescription':
        'Find approved recordings by title, artist, or Zema mode.',
    'catalogSoon': 'Content catalog coming soon',
    'yourListening': 'Your listening',
    'yourListeningDescription':
        'Your saved Mezmur and Zema playlists will appear here soon.',
    'syncFavorites': 'Sync Favorites',
    'syncUnavailable':
        'Favorites sync is not available until account services are connected.',
    'rightsNotice': 'The app will only publish content with appropriate permission and attribution.',
    'scriptureTitle': 'Scripture and prayer',
    'scriptureMessage': 'Licensed and reviewed Bible text, Agpeya prayers, and verse links will be added after source permissions and theological review are confirmed.',
    'studioTitle': 'Audio studio',
    'studioDescription': 'Use your own recording and lyrics to prepare a traditional-style accompaniment.',
    'tapToUpload': 'Tap to Upload Audio File',
    'promptLabel': 'Prompt',
    'promptHint': 'Describe the accompaniment you want, such as a gentle 6/8 kebero pulse with kirar and washint.',
    'lyricsLabel': 'Lyrics',
    'lyricsHint': 'Paste lyrics you have permission to use',
    'kignitLabel': 'Kignit (Mode)',
    'assistiveAudioNotice': 'Audio assistance uses your uploaded recording and supplied lyrics. It does not compose liturgical lyrics or melodies.',
    'convertAudio': 'Convert Audio to Mezmur',
    'audioPickerFailed': 'Could not open the audio file picker.',
    'selectAudioFirst': 'Choose an audio file before continuing.',
    'addLyricsFirst': 'Add the lyrics you want to use before continuing.',
    'backendNotConfigured': 'Studio service is not configured. Set STUDIO_API_BASE_URL to your trusted HTTPS backend.',
    'backendInvalidResponse': 'The studio service returned an invalid response. Please try again later.',
    'conversionFailed':
        'The audio conversion request failed. Please try again later.',
    'conversionQueued': 'Conversion queued. Job ID: {id}',
    'calendarTitle': 'Ethiopian Orthodox Calendar',
    'ethiopianYear': 'Ethiopian year {year}',
    'fastingPeriods': 'Fasting periods',
    'feastDays': 'Feast days',
    'calendarMethodNotice': 'Dates are calculated locally from Ethiopian calendar rules and the Orthodox Paschal cycle. Confirm liturgical observances with your parish.',
    'event_nineveh': 'Fast of Nineveh',
    'event_great_fast': 'Great Fast (Hudadi)',
    'event_prophets_fast': 'Fast of the Prophets',
    'event_apostles_fast': 'Fast of the Apostles',
    'event_filseta_fast': 'Fast of the Assumption (Filseta)',
    'event_meskel': 'Meskel (Finding of the True Cross)',
    'event_christmas': 'Genna (Christmas)',
    'event_timkat': 'Timkat (Epiphany)',
    'event_palm_sunday': 'Hosanna (Palm Sunday)',
    'event_good_friday': 'Good Friday',
    'event_fasika': 'Fasika (Easter)',
    'event_ascension': 'Ascension',
    'event_pentecost': 'Pentecost',
  },
  'am': {
    'library': 'ቤተ-መዛግብት',
    'scripture': 'ቅዱሳት መጻሕፍት',
    'studio': 'ስቱዲዮ',
    'calendar': 'የዓመት መቁጠሪያ',
    'language': 'ቋንቋ',
    'welcome': 'እንኳን ደህና መጡ',
    'welcomeDescription':
        'ለኢትዮጵያ ኦርቶዶክስ ተዋሕዶ ዜማ፣ መዝሙር፣ ቅኔ እና መንፈሳዊ ትምህርት የተዘጋጀ ቦታ።',
    'exploreLibrary': 'መዝሙሮችን ይፈልጉ',
    'exploreDescription': 'በርዕስ፣ በዘማሪ ወይም በዜማ ስልት የተገመገሙ ቅጂዎችን ያግኙ።',
    'catalogSoon': 'የይዘት ማውጫው በቅርቡ ይቀርባል',
    'yourListening': 'የእርስዎ ማዳመጫ',
    'yourListeningDescription': 'ያስቀመጧቸው የመዝሙር እና የዜማ ዝርዝሮች በቅርቡ እዚህ ይታያሉ።',
    'syncFavorites': 'ተወዳጆችን አመሳስል',
    'syncUnavailable': 'የመለያ አገልግሎት እስኪገናኝ ድረስ ማመሳሰል አይቻልም።',
    'rightsNotice': 'ፈቃድና ምንጭ በትክክል የተጠበቀላቸው ይዘቶች ብቻ ይቀርባሉ።',
    'scriptureTitle': 'ቅዱሳት መጻሕፍትና ጸሎት',
    'scriptureMessage': 'ፈቃድ ያላቸውና የተገመገሙ የመጽሐፍ ቅዱስ ጽሑፎች፣ የአግያ ጸሎቶችና የጥቅስ አገናኞች የምንጭ ፈቃድና ሥነ-መለኮታዊ ግምገማ ከተረጋገጡ በኋላ ይጨመራሉ።',
    'studioTitle': 'የድምፅ ስቱዲዮ',
    'studioDescription': 'የራስዎን ቅጂና ግጥም በመጠቀም ባህላዊ የድምፅ አጃቢ ያዘጋጁ።',
    'tapToUpload': 'የድምፅ ፋይል ለመጫን ይንኩ',
    'promptLabel': 'መመሪያ',
    'promptHint': 'የሚፈልጉትን አጃቢ ይግለጹ፤ ለምሳሌ የዝግታ 6/8 ከበሮ ምት ከክራርና ዋሽንት ጋር።',
    'lyricsLabel': 'ግጥም',
    'lyricsHint': 'ለመጠቀም ፈቃድ ያለዎትን ግጥም ያስገቡ',
    'kignitLabel': 'ቅኝት',
    'assistiveAudioNotice': 'የድምፅ እገዛው የጫኑትን ቅጂና ያቀረቡትን ግጥም ይጠቀማል፤ የሥርዓተ አምልኮ ግጥም ወይም ዜማ በራሱ አይፈጥርም።',
    'convertAudio': 'ድምፁን ወደ መዝሙር ቀይር',
    'audioPickerFailed': 'የድምፅ ፋይል መምረጫውን መክፈት አልተቻለም።',
    'selectAudioFirst': 'ከመቀጠልዎ በፊት የድምፅ ፋይል ይምረጡ።',
    'addLyricsFirst': 'ከመቀጠልዎ በፊት ሊጠቀሙበት የሚፈልጉትን ግጥም ያስገቡ።',
    'backendNotConfigured': 'የስቱዲዮ አገልግሎት አልተዋቀረም። STUDIO_API_BASE_URL ያዘጋጁ።',
    'backendInvalidResponse':
        'የስቱዲዮ አገልግሎቱ ትክክል ያልሆነ ምላሽ ሰጥቷል። እባክዎ ቆይተው ይሞክሩ።',
    'conversionFailed': 'የድምፅ ለውጡ አልተሳካም። እባክዎ ቆይተው ይሞክሩ።',
    'conversionQueued': 'ለውጡ ተሰልፏል። የሥራ ቁጥር፦ {id}',
    'calendarTitle': 'የኢትዮጵያ ኦርቶዶክስ የዓመት መቁጠሪያ',
    'ethiopianYear': 'ዓመተ ምሕረት {year}',
    'fastingPeriods': 'የጾም ወቅቶች',
    'feastDays': 'በዓላት',
    'calendarMethodNotice': 'ቀኖቹ በኢትዮጵያ የዓመት አቆጣጠርና በፋሲካ ዑደት መሠረት በአካባቢው ይሰላሉ። የቤተ ክርስቲያን በዓላትን ከአጥቢያዎ ያረጋግጡ።',
    'event_nineveh': 'ጾመ ነነዌ',
    'event_great_fast': 'ዐቢይ ጾም (ሁዳዴ)',
    'event_prophets_fast': 'ጾመ ነቢያት',
    'event_apostles_fast': 'ጾመ ሐዋርያት',
    'event_filseta_fast': 'ጾመ ፍልሰታ',
    'event_meskel': 'መስቀል',
    'event_christmas': 'ገና',
    'event_timkat': 'ጥምቀት',
    'event_palm_sunday': 'ሆሳዕና',
    'event_good_friday': 'ስቅለት',
    'event_fasika': 'ፋሲካ',
    'event_ascension': 'ዕርገት',
    'event_pentecost': 'ጰራቅሊጦስ',
  },
  'ti': {
    'library': 'ቤተ-መዛግብቲ',
    'scripture': 'ቅዱሳት መጻሕፍቲ',
    'studio': 'ስቱድዮ',
    'calendar': 'ዓውደ ዓመት',
    'language': 'ቋንቋ',
    'welcome': 'እንቋዕ ብደሓን መጻእኩም',
    'welcomeDescription':
        'ንኢትዮጵያዊ ኦርቶዶክስ ተዋሕዶ ዜማ፣ መዝሙር፣ ቅኔን መንፈሳዊ ትምህርትን ዝተዳለወ ቦታ።',
    'exploreLibrary': 'መዝሙራት ድለዩ',
    'exploreDescription': 'ብርእሲ፣ ብዘማሪ ወይ ብዜማ ስልቲ ዝተገምገሙ ቅዳሓት ርኸቡ።',
    'catalogSoon': 'ማውጫ ትሕዝቶ ኣብ ቀረባ ክቐርብ እዩ',
    'yourListening': 'ምስማዕኩም',
    'yourListeningDescription':
        'ዘቐመጥኩሞም ናይ መዝሙርን ዜማን ዝርዝራት ኣብ ቀረባ ኣብዚ ክረኣዩ እዮም።',
    'syncFavorites': 'ፍቱዋት ኣመሳስሉ',
    'syncUnavailable': 'ኣገልግሎት ሕሳብ ክሳብ ዝጅምር ምስምሳል ኣይከኣልን።',
    'rightsNotice': 'ብፍቓድን ብግቡእ ምንጭን ዝተደገፈ ትሕዝቶ ጥራይ እዩ ዝቐርብ።',
    'scriptureTitle': 'ቅዱሳት መጻሕፍትን ጸሎትን',
    'scriptureMessage': 'ፍቓድ ዘለዎምን ዝተገምገሙን ጽሑፋት መጽሓፍ ቅዱስ፣ ጸሎታት ኣግያን መላግቦታት ጥቕስን ድሕሪ ምርግጋጽ ፍቓድ ምንጭን ስነ-መለኮታዊ ግምገማን ክውሰኹ እዮም።',
    'studioTitle': 'ስቱድዮ ድምጺ',
    'studioDescription': 'ናይ ባዕልኹም ቅዳሕን ግጥምን ተጠቒምኩም ባህላዊ ኣጃቢ ድምጺ ኣዳልዉ።',
    'tapToUpload': 'ፋይል ድምጺ ንምጽዓን ጠውቑ',
    'promptLabel': 'መምርሒ',
    'promptHint': 'እቲ እትደልይዎ ኣጃቢ ግለጹ፤ ንኣብነት ዝህድእ 6/8 ምት ከበሮ ምስ ክራርን ዋሽንትን።',
    'lyricsLabel': 'ግጥሚ',
    'lyricsHint': 'ክትጥቀሙሉ ፍቓድ ዘለኩም ግጥሚ ኣእትዉ',
    'kignitLabel': 'ቅኝት',
    'assistiveAudioNotice': 'ሓገዝ ድምጺ ነቲ ዝጸዓንኩሞ ቅዳሕን ዝሃብኩሞ ግጥምን ይጥቀም። ግጥሚ ወይ ዜማ ሥርዓተ ኣምልኾ ብርእሱ ኣይፈጥርን።',
    'convertAudio': 'ድምጺ ናብ መዝሙር ቀይሩ',
    'audioPickerFailed': 'መምረጺ ፋይል ድምጺ ምኽፋት ኣይተኻእለን።',
    'selectAudioFirst': 'ቅድሚ ምቕጻልኩም ፋይል ድምጺ ምረጹ።',
    'addLyricsFirst': 'ቅድሚ ምቕጻልኩም ክትጥቀሙሉ እትደልይዎ ግጥሚ ኣእትዉ።',
    'backendNotConfigured': 'ኣገልግሎት ስቱድዮ ኣይተዳለወን። STUDIO_API_BASE_URL ኣዳልዉ።',
    'backendInvalidResponse': 'ኣገልግሎት ስቱድዮ ጌጋ መልሲ ሂቡ። በጃኹም ደሓር ፈትኑ።',
    'conversionFailed': 'ምቕያር ድምጺ ኣይተዓወተን። በጃኹም ደሓር ፈትኑ።',
    'conversionQueued': 'ምቕያር ተሰሪዑ። መለለዪ ስራሕ፦ {id}',
    'calendarTitle': 'ኦርቶዶክሳዊ ኢትዮጵያዊ ዓውደ ዓመት',
    'ethiopianYear': 'ዓመተ ምሕረት {year}',
    'fastingPeriods': 'እዋናት ጾም',
    'feastDays': 'በዓላት',
    'calendarMethodNotice':
        'ዕለታት ብሕግታት ዓውደ ዓመት ኢትዮጵያን ዑደት ፋሲካን ኣብ ባይታ ይሕሰቡ። ኣብ ኣጥቢያኹም ኣረጋግጹ።',
    'event_nineveh': 'ጾመ ነነዌ',
    'event_great_fast': 'ዓቢይ ጾም (ሁዳዴ)',
    'event_prophets_fast': 'ጾመ ነቢያት',
    'event_apostles_fast': 'ጾመ ሓዋርያት',
    'event_filseta_fast': 'ጾመ ፍልሰታ',
    'event_meskel': 'መስቀል',
    'event_christmas': 'ገና',
    'event_timkat': 'ጥምቀት',
    'event_palm_sunday': 'ሆሳዕና',
    'event_good_friday': 'ስቅለት',
    'event_fasika': 'ፋሲካ',
    'event_ascension': 'ዕርገት',
    'event_pentecost': 'ጰራቅሊጦስ',
  },
  'om': {
    'library': 'Kuusaa',
    'scripture': 'Kitaaba Qulqulluu',
    'studio': 'Istuudiyoo',
    'calendar': 'Kalandara',
    'language': 'Afaan',
    'welcome': 'Baga nagaan dhuftan',
    'welcomeDescription': 'Iddoo Zema, Mezmur, Qine fi barumsa hafuuraa Ortodoksii Tewaahidoo Itoophiyaa kabaju.',
    'exploreLibrary': 'Kuusaa sakatta’aa',
    'exploreDescription': 'Sagantaalee mirkanaa’an maqaa, faarfataa ykn haala Zemaatiin barbaadaa.',
    'catalogSoon': 'Kuusaan qabiyyee yeroo dhiyootti ni dhufa',
    'yourListening': 'Dhaggeeffannaa keessan',
    'yourListeningDescription': 'Tarree Mezmur fi Zema kanneen olkaa’attan yeroo dhiyootti asitti mul’atu.',
    'syncFavorites': 'Filatamoo wal-simsiisi',
    'syncUnavailable': 'Tajaajilli herregaa hanga walitti hidhamutti wal-simsiisuun hin danda’amu.',
    'rightsNotice':
        'Qabiyyeen hayyamaa fi madda sirrii qabu qofa ni maxxanfama.',
    'scriptureTitle': 'Kitaaba Qulqulluu fi kadhannaa',
    'scriptureMessage': 'Barreeffamni Kitaaba Qulqulluu, kadhannaan Agpeya fi hidhiinsi caqasaa hayyama maddaafi qorannoon ti’ooloojii erga mirkanaa’anii booda dabalamu.',
    'studioTitle': 'Istuudiyoo sagalee',
    'studioDescription': 'Sagalee fi jechoota mataa keessanii fayyadamuun muuziqaa duubbee aadaa qopheessaa.',
    'tapToUpload': 'Faayilii sagalee olkaa’uuf tuqi',
    'promptLabel': 'Ajaja',
    'promptHint': 'Muuziqaa duubbee barbaaddan ibsaa; fakkeenyaaf rukuttaa kebero 6/8 laafaa, kirar fi washint waliin.',
    'lyricsLabel': 'Jechoota faaruu',
    'lyricsHint': 'Jechoota itti fayyadamuuf hayyama qabdan maxxansaa',
    'kignitLabel': 'Kignit (Haala)',
    'assistiveAudioNotice': 'Gargaarsi sagalee kun sagalee olkaa’ame fi jechoota dhiyaatan fayyadama. Jechoota liturgii ykn muuziqaa ofumaan hin barreessu.',
    'convertAudio': 'Sagalee gara Mezmur jijjiiri',
    'audioPickerFailed': 'Filataan faayilii sagalee banuun hin danda’amne.',
    'selectAudioFirst': 'Itti fufuu dura faayilii sagalee filadhaa.',
    'addLyricsFirst':
        'Itti fufuu dura jechoota itti fayyadamuu barbaaddan galchaa.',
    'backendNotConfigured':
        'Tajaajilli istuudiyoo hin qindaa’in. STUDIO_API_BASE_URL qindeessaa.',
    'backendInvalidResponse': 'Tajaajilli istuudiyoo deebii sirrii hin taane kenne. Maaloo booda irra deebi’aa.',
    'conversionFailed':
        'Jijjiirraan sagalee hin milkoofne. Maaloo booda irra deebi’aa.',
    'conversionQueued': 'Jijjiirraan tarree keessa gale. Lakkoofsa hojii: {id}',
    'calendarTitle': 'Kalandara Ortodoksii Itoophiyaa',
    'ethiopianYear': 'Bara Itoophiyaa {year}',
    'fastingPeriods': 'Yeroowwan soomaa',
    'feastDays': 'Guyyoota ayyaanaa',
    'calendarMethodNotice': 'Guyyoonni kun seera kalandara Itoophiyaa fi marsaa Faasikaa irratti hundaa’uun naannoo irratti shallagamu. Ayyaana mana amantaa keessanii mirkaneessaa.',
    'event_nineveh': 'Sooma Niiwwee',
    'event_great_fast': 'Sooma Guddaa (Hudadi)',
    'event_prophets_fast': 'Sooma Raajotaa',
    'event_apostles_fast': 'Sooma Ergamootaa',
    'event_filseta_fast': 'Sooma Filsetaa',
    'event_meskel': 'Masqalaa',
    'event_christmas': 'Gannaa (Ayyaana Dhalootaa)',
    'event_timkat': 'Cuuphaa',
    'event_palm_sunday': 'Hosaa’inaa',
    'event_good_friday': 'Jimaata Gaarii',
    'event_fasika': 'Faasikaa',
    'event_ascension': 'Ol-ba’iinsa',
    'event_pentecost': 'Pheenxeqostee',
  },
};
