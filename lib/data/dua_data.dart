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
  Dua(
    id: 'ismi_azam_uzun',
    title: 'İsm-i Azam Duası (lang)',
    arabic: 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ\n'
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّ لَكَ الْحَمْدَ لَا إِلَهَ إِلَّا أَنْتَ '
        'الْمَنَّانُ يَا حَنَّانُ يَا مَنَّانُ يَا بَدِيعَ السَّمَاوَاتِ وَالْأَرْضِ '
        'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ يَا حَيُّ يَا قَيُّومُ\n'
        'لَا إِلَهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ\n'
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ بِأَنِّي أَشْهَدُ أَنَّكَ أَنْتَ اللَّهُ '
        'لَا إِلَهَ إِلَّا أَنْتَ الْأَحَدُ الصَّمَدُ الَّذِي لَمْ يَلِدْ '
        'وَلَمْ يُولَدْ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ\n'
        'الم ۝ اللَّهُ لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ\n'
        'وَإِلَهُكُمْ إِلَهٌ وَاحِدٌ لَا إِلَهَ إِلَّا هُوَ الرَّحْمَنُ الرَّحِيمُ\n'
        'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ يَا أَرْحَمَ الرَّاحِمِينَ\n'
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّكَ أَنْتَ اللَّهُ لَا إِلَهَ إِلَّا أَنْتَ '
        'الْوَاحِدُ الْأَحَدُ الْفَرْدُ الصَّمَدُ الَّذِي لَمْ يَلِدْ '
        'وَلَمْ يُولَدْ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ\n'
        'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ الْمُلْكُ '
        'وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ\n'
        'لَا إِلَهَ إِلَّا اللَّهُ وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ '
        'الْعَلِيِّ الْعَظِيمِ\n'
        'أَسْأَلُكَ بِاسْمِكَ الْأَعَزِّ الْأَجَلِّ الْأَكْرَمِ\n'
        'رَبِّ رَبِّ رَبِّ يَا رَبِّ يَا رَبِّ يَا رَبِّ\n'
        'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ الْمُلْكُ '
        'وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ\n'
        'الْحَمْدُ لِلَّهِ وَسُبْحَانَ اللَّهِ وَالْحَمْدُ لِلَّهِ وَلَا إِلَهَ إِلَّا اللَّهُ '
        'وَاللَّهُ أَكْبَرُ وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ الْعَلِيِّ الْعَظِيمِ',
    transliteration: 'Bismillâhirrahmânirrahîm.\n'
        'Allâhümme innî es\'elüke bi-enne leke\'l-hamdü lâ ilâhe illâ '
        'ente\'l-Mennânü, yâ Hannânü, yâ Mennânü, yâ Bedî\'as-semâvâti '
        've\'l-ard, yâ Zel-celâli vel-ikrâm, yâ Hayyu yâ Kayyûm.\n'
        'Lâ ilâhe illâ ente sübhâneke innî küntü mine\'z-zâlimîn.\n'
        'Allâhümme innî es\'elüke bi-ennî eşhedü enneke ente\'llâhü lâ ilâhe '
        'illâ ente\'l-Ehadü\'s-Samedüllezî lem yelid ve lem yûled ve lem '
        'yekün lehû küfüven ehad.\n'
        'Elif Lâm Mîm. Allâhü lâ ilâhe illâ Hüve\'l-Hayyu\'l-Kayyûm.\n'
        'Ve ilâhüküm ilâhün vâhidün lâ ilâhe illâ Hüve\'r-Rahmânü\'r-Rahîm.\n'
        'Yâ Zel-celâli vel-ikrâm, yâ Erhame\'r-Râhimîn.\n'
        'Allâhümme innî es\'elüke bi-enneke ente\'llâhü lâ ilâhe illâ '
        'ente\'l-Vâhidü\'l-Ehadü\'l-Ferdü\'s-Samedüllezî lem yelid ve lem '
        'yûled ve lem yekün lehû küfüven ehad.\n'
        'Lâ ilâhe illallâhü vahdehû lâ şerîke leh, lehü\'l-mülkü ve '
        'lehü\'l-hamdü ve Hüve alâ külli şey\'in kadîr.\n'
        'Lâ ilâhe illallâhü ve lâ havle ve lâ kuvvete illâ '
        'billâhi\'l-Aliyyi\'l-Azîm.\n'
        'Es\'elüke bismike\'l-e\'azzi\'l-ecelli\'l-ekrem.\n'
        'Rabbi, Rabbi, Rabbi, yâ Rabbi, yâ Rabbi, yâ Rabbi.\n'
        'Lâ ilâhe illallâhü vahdehû lâ şerîke leh, lehü\'l-mülkü ve '
        'lehü\'l-hamdü ve Hüve alâ külli şey\'in kadîr.\n'
        'Elhamdülillâhi ve sübhânallâhi ve\'l-hamdülillâhi ve lâ ilâhe '
        'illallâhü vallâhü ekber, ve lâ havle ve lâ kuvvete illâ '
        'billâhi\'l-Aliyyi\'l-Azîm.',
    meaning: 'Im Namen Allahs, des Allerbarmers, des Barmherzigen.\n'
        'O Allah, ich bitte Dich, denn Dir gebührt alles Lob. Es gibt keinen '
        'Gott außer Dir, dem Gnadenreichen. O Liebevoller, o Gnadenreicher, '
        'o Schöpfer der Himmel und der Erde, o Herr der Majestät und der '
        'Ehre, o Lebendiger, o Beständiger.\n'
        'Es gibt keinen Gott außer Dir, gepriesen seist Du – ich gehörte '
        'wahrlich zu den Unrechttuenden (Gebet des Propheten Yunus).\n'
        'O Allah, ich bitte Dich und bezeuge, dass Du Allah bist, außer dem '
        'es keinen Gott gibt, der Eine, der Absolute, der nicht zeugt und '
        'nicht gezeugt wurde und dem niemand gleich ist.\n'
        'Elif Lâm Mîm. Allah – es gibt keinen Gott außer Ihm, dem '
        'Lebendigen, dem Beständigen.\n'
        'Euer Gott ist ein einziger Gott; es gibt keinen Gott außer Ihm, '
        'dem Allerbarmer, dem Barmherzigen.\n'
        'O Herr der Majestät und der Ehre, o Barmherzigster der '
        'Barmherzigen.\n'
        'O Allah, ich bitte Dich, denn Du bist Allah, außer dem es keinen '
        'Gott gibt, der Einzige, der Eine, der Einzigartige, der Absolute, '
        'der nicht zeugt und nicht gezeugt wurde und dem niemand gleich ist.\n'
        'Es gibt keinen Gott außer Allah allein, Er hat keinen Teilhaber. '
        'Ihm gehört die Herrschaft und Ihm gebührt das Lob, und Er hat '
        'Macht über alle Dinge.\n'
        'Es gibt keinen Gott außer Allah, und es gibt keine Macht und keine '
        'Kraft außer bei Allah, dem Erhabenen, dem Gewaltigen.\n'
        'Ich bitte Dich bei Deinem mächtigsten, erhabensten und edelsten '
        'Namen.\n'
        'Mein Herr, mein Herr, mein Herr – o mein Herr, o mein Herr, '
        'o mein Herr.\n'
        'Es gibt keinen Gott außer Allah allein, Er hat keinen Teilhaber. '
        'Ihm gehört die Herrschaft und Ihm gebührt das Lob, und Er hat '
        'Macht über alle Dinge.\n'
        'Alles Lob gebührt Allah, gepriesen ist Allah, alles Lob gebührt '
        'Allah, es gibt keinen Gott außer Allah, Allah ist der Größte, und '
        'es gibt keine Macht und keine Kraft außer bei Allah, dem '
        'Erhabenen, dem Gewaltigen.',
    howOften: 'Keine feste Anzahl im Koran oder in der Sunna (Diyanet: '
        '„İsm-i Azam“ ist ein Name Allahs, kein eigenes Gebet). '
        'Diese Fassung ist aus Hadith-Gebeten und Koranversen '
        'zusammengestellt.\n'
        'Verbreitete Praxis: 3, 7, 11, 41 oder 111× – Brauch, nicht '
        'vorgeschrieben. Zähler steht auf 11.',
    source: 'Okunuş nach sabah.com.tr · Bestandteile: Tirmizî, İbn Mâce, '
        'Ebû Dâvûd, Enbiyâ 21/87, Âl-i İmrân 3/1-2, Bakara 2/163',
    target: 11,
  ),
];
