import '../models/dua.dart';

/// Vordefinierte Gebete.
///
/// Neues Gebet hinzufügen: einen weiteren Eintrag anhängen
/// und eine neue, eindeutige `id` vergeben.
const List<Dua> kDuaList = [
  Dua(
    id: 'subhaneke',
    title: 'Sübhaneke',
    arabic: 'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ وَتَبَارَكَ اسْمُكَ '
        'وَتَعَالَى جَدُّكَ وَلَا إِلَهَ غَيْرُكَ',
    transliteration: 'Sübhânekellâhümme ve bihamdik ve tebârakesmük '
        've teâlâ ceddük ve lâ ilâhe ğayruk.',
    meaning: 'O Allah, Du bist frei von allen Mängeln, und ich preise Dich. '
        'Gesegnet ist Dein Name, erhaben ist Deine Majestät, '
        'und es gibt keinen Gott außer Dir.',
    howOften: 'In jedem Namaz 1× – im ersten Rekat direkt nach dem '
        'Eröffnungs-Tekbir (Sünnet), leise gelesen.\n'
        'Der Zusatz „ve celle senâük“ wird nur im Totengebet '
        '(Cenaze-Namaz) gesprochen.',
    source: 'Ebû Dâvûd, Tirmizî · Diyanet Namaz İlmihali',
  ),
  Dua(
    id: 'ismi_azam_mennan',
    title: 'İsm-i Azam – Dua 1',
    arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّ لَكَ الْحَمْدَ لَا إِلَهَ '
        'إِلَّا أَنْتَ الْمَنَّانُ بَدِيعُ السَّمَاوَاتِ وَالْأَرْضِ '
        'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ يَا حَيُّ يَا قَيُّومُ',
    transliteration: 'Allâhümme innî es\'elüke bi-enne lekel-hamd, '
        'lâ ilâhe illâ entel-Mennân, Bedîus-semâvâti vel-ard, '
        'yâ Zel-celâli vel-ikrâm, yâ Hayyu yâ Kayyûm.',
    meaning: 'O Allah, ich bitte Dich, denn Dir gebührt alles Lob. '
        'Es gibt keinen Gott außer Dir, dem Gnadenreichen, dem Schöpfer '
        'der Himmel und der Erde. O Herr der Majestät und der Ehre, '
        'o Lebendiger, o Beständiger.',
    howOften: 'Keine feste Anzahl im Koran oder in der Sunna (Diyanet). '
        'Der Prophet hörte einen Gefährten nach dem Namaz so beten und sagte, '
        'er habe mit Allahs größtem Namen (İsm-i Azam) gebetet.\n'
        'Verbreitete Praxis: 11× – Brauch, nicht vorgeschrieben.',
    source: 'Tirmizî, İbn Mâce, Nesâî · Diyanet Din İşleri Yüksek Kurulu',
    target: 11,
  ),
  Dua(
    id: 'ismi_azam_ehad',
    title: 'İsm-i Azam – Dua 2',
    arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّكَ أَنْتَ اللَّهُ الْأَحَدُ '
        'الصَّمَدُ الَّذِي لَمْ يَلِدْ وَلَمْ يُولَدْ '
        'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
    transliteration: 'Allâhümme innî es\'elüke bi-enneke entallâhül-Ehadüs-Samed, '
        'ellezî lem yelid ve lem yûled ve lem yekün lehû küfüven ehad.',
    meaning: 'O Allah, ich bitte Dich, denn Du bist Allah, der Eine, '
        'der Absolute, der nicht zeugt und nicht gezeugt wurde, '
        'und dem niemand gleich ist.',
    howOften: 'Keine feste Anzahl im Koran oder in der Sunna (Diyanet). '
        'Gilt nach Ibn Hadschar als die am besten belegte Überlieferung '
        'zum İsm-i Azam.\n'
        'Verbreitete Praxis: 11× – Brauch, nicht vorgeschrieben.',
    source: 'Ebû Dâvûd, Tirmizî (Büreyde-Hadith) · Diyanet',
    target: 11,
  ),
];
