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
    arabic: 'اَللّٰهُمَّ يَا حَيُّ يَا قَيُّومُ! يَا إِلٰهَنَا وَإِلٰهَ كُلِّ شَيْءٍ '
        'إِلٰهًا وَاحِدًا، لَا إِلٰهَ إِلَّا أَنْتَ، يَا ذَا الْجَلَالِ وَالْإِكْرَامِ!\n'
        'اَللّٰهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّ لَكَ الْحَمْدُ لَا إِلٰهَ إِلَّا أَنْتَ '
        'الْحَنَّانُ الْمَنَّانُ بَدِيعُ السَّمَاوَاتِ وَالْأَرْضِ! '
        'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ! يَا حَيُّ يَا قَيُّومُ!\n'
        'اَللّٰهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّكَ أَنْتَ اللهُ الَّذِي لَا إِلٰهَ إِلَّا أَنْتَ '
        'الْأَحَدُ الصَّمَدُ الَّذِي لَمْ يَلِدْ وَلَمْ يُولَدْ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ، '
        'وَإِلٰهُكُمْ إِلٰهٌ وَاحِدٌ لَا إِلٰهَ إِلَّا هُوَ الرَّحْمٰنُ الرَّحِيمُ، '
        'لَا إِلٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ،\n'
        'اَللّٰهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّكَ أَحَدٌ صَمَدٌ لَمْ تَتَّخِذْ صَاحِبَةً وَلَا وَلَدًا،\n'
        'اَللّٰهُمَّ لَكَ الْحَمْدُ لَا إِلٰهَ إِلَّا أَنْتَ يَا حَنَّانُ يَا مَنَّانُ! '
        'يَا بَدِيعَ السَّمَاوَاتِ وَالْأَرْضِ! يَا ذَا الْجَلَالِ وَالْإِكْرَامِ! '
        'لَا إِلٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ، '
        'وَإِلٰهُكُمْ إِلٰهٌ وَاحِدٌ لَا إِلٰهَ إِلَّا اللهُ هُوَ الرَّحْمٰنُ الرَّحِيمُ، '
        'لَا إِلٰهَ إِلَّا هُوَ، لَهُ الْأَسْمَاءُ الْحُسْنٰى يَا ظَاهِرُ! يَا قَيُّومُ!\n'
        'اَللّٰهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّكَ أَحَدٌ صَمَدٌ لَمْ يَلِدْ وَلَمْ يُولَدْ '
        'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ،\n'
        'اَللّٰهُمَّ إِنِّي أَسْأَلُكَ بِأَنَّ لَكَ الْحَمْدُ أَنْتَ اللهُ الَّذِي لَا إِلٰهَ '
        'إِلَّا أَنْتَ الْمَنَّانُ بَدِيعُ السَّمَاوَاتِ وَالْأَرْضِ '
        'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ! يَا حَيُّ! يَا قَيُّومُ!\n'
        'أَحْرَزْتُ نَفْسِي بِالْحَيِّ الَّذِي لَا يَمُوتُ، '
        'وَأَلْجَأْتُ ظَهْرِي لِلْحَيِّ الْقَيُّومِ، '
        'لَا إِلٰهَ إِلَّا أَنْتَ نِعْمَ الْقَادِرُ، '
        'لَا إِلٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ، '
        'وَأُفَوِّضُ أَمْرِي إِلَى اللهِ إِنَّ اللهَ بَصِيرٌ بِالْعِبَادِ، '
        'وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللهِ الْعَلِيِّ الْعَظِيمِ.',
    transliteration: 'Allâhümme yâ Hayyu yâ Kayyûm! Yâ ilâhenâ ve ilâhe '
        'külli şey\'in ilâhen vâhidâ, lâ ilâhe illâ ente, '
        'yâ Ze\'l-celâli ve\'l-ikrâm!\n'
        'Allâhümme innî es\'elüke bi-enne leke\'l-hamdü lâ ilâhe illâ '
        'ente\'l-Hannânü\'l-Mennânü Bedîu\'s-semâvâti ve\'l-ard! '
        'Yâ Ze\'l-celâli ve\'l-ikrâm! Yâ Hayyu yâ Kayyûm!\n'
        'Allâhümme innî es\'elüke bi-enneke ente\'llâhü\'llezî lâ ilâhe illâ '
        'ente\'l-Ehadü\'s-Samedü\'llezî lem yelid ve lem yûled ve lem yekün '
        'lehû küfüven ehad. Ve ilâhüküm ilâhün vâhid, lâ ilâhe illâ '
        'Hüve\'r-Rahmânü\'r-Rahîm. Lâ ilâhe illâ Hüve\'l-Hayyu\'l-Kayyûm.\n'
        'Allâhümme innî es\'elüke bi-enneke Ehadün Samedün lem tettehiz '
        'sâhibeten ve lâ veledâ.\n'
        'Allâhümme leke\'l-hamdü lâ ilâhe illâ ente yâ Hannânü yâ Mennân! '
        'Yâ Bedîa\'s-semâvâti ve\'l-ard! Yâ Ze\'l-celâli ve\'l-ikrâm! '
        'Lâ ilâhe illâ Hüve\'l-Hayyu\'l-Kayyûm. Ve ilâhüküm ilâhün vâhid, '
        'lâ ilâhe illallâhü Hüve\'r-Rahmânü\'r-Rahîm. Lâ ilâhe illâ Hû, '
        'lehü\'l-esmâü\'l-hüsnâ, yâ Zâhiru yâ Kayyûm!\n'
        'Allâhümme innî es\'elüke bi-enneke Ehadün Samedün lem yelid ve lem '
        'yûled ve lem yekün lehû küfüven ehad.\n'
        'Allâhümme innî es\'elüke bi-enne leke\'l-hamdü ente\'llâhü\'llezî '
        'lâ ilâhe illâ ente\'l-Mennânü Bedîu\'s-semâvâti ve\'l-ard, '
        'yâ Ze\'l-celâli ve\'l-ikrâm! Yâ Hayyu! Yâ Kayyûm!\n'
        'Ahraztü nefsî bi\'l-Hayyi\'llezî lâ yemût, ve elce\'tü zahrî '
        'li\'l-Hayyi\'l-Kayyûm. Lâ ilâhe illâ ente ni\'me\'l-Kâdir. '
        'Lâ ilâhe illâ ente sübhâneke innî küntü mine\'z-zâlimîn. '
        'Ve üfevvidu emrî ila\'llâh, inna\'llâhe basîrun bi\'l-ibâd. '
        'Ve lâ havle ve lâ kuvvete illâ bi\'llâhi\'l-Aliyyi\'l-Azîm.',
    meaning: 'O Allah, o Lebendiger, o Beständiger! O unser Gott und Gott '
        'aller Dinge, ein einziger Gott – es gibt keinen Gott außer Dir, '
        'o Herr der Majestät und der Ehre!\n'
        'O Allah, ich bitte Dich, denn Dir gebührt alles Lob. Es gibt keinen '
        'Gott außer Dir, dem Liebevollen, dem Gnadenreichen, dem Schöpfer der '
        'Himmel und der Erde. O Herr der Majestät und der Ehre! '
        'O Lebendiger, o Beständiger!\n'
        'O Allah, ich bitte Dich, denn Du bist Allah, außer dem es keinen Gott '
        'gibt, der Eine, der Absolute, der nicht zeugt und nicht gezeugt wurde '
        'und dem niemand gleich ist. Euer Gott ist ein einziger Gott; es gibt '
        'keinen Gott außer Ihm, dem Allerbarmer, dem Barmherzigen. Es gibt '
        'keinen Gott außer Ihm, dem Lebendigen, dem Beständigen.\n'
        'O Allah, ich bitte Dich, denn Du bist der Eine, der Absolute, der '
        'sich weder Gefährtin noch Kind genommen hat.\n'
        'O Allah, Dir gebührt alles Lob, es gibt keinen Gott außer Dir, '
        'o Liebevoller, o Gnadenreicher! O Schöpfer der Himmel und der Erde! '
        'O Herr der Majestät und der Ehre! Es gibt keinen Gott außer Ihm, dem '
        'Lebendigen, dem Beständigen. Euer Gott ist ein einziger Gott; es gibt '
        'keinen Gott außer Allah, dem Allerbarmer, dem Barmherzigen. Es gibt '
        'keinen Gott außer Ihm, Ihm gehören die schönsten Namen. '
        'O Offenbarer, o Beständiger!\n'
        'O Allah, ich bitte Dich, denn Du bist der Eine, der Absolute, der '
        'nicht zeugt und nicht gezeugt wurde und dem niemand gleich ist.\n'
        'O Allah, ich bitte Dich, denn Dir gebührt alles Lob. Du bist Allah, '
        'außer dem es keinen Gott gibt, der Gnadenreiche, der Schöpfer der '
        'Himmel und der Erde. O Herr der Majestät und der Ehre! O Lebendiger! '
        'O Beständiger!\n'
        'Ich stelle mich unter den Schutz des Lebendigen, der nicht stirbt, '
        'und lehne meinen Rücken an den Lebendigen, den Beständigen. Es gibt '
        'keinen Gott außer Dir – wie vortrefflich ist Deine Allmacht! Es gibt '
        'keinen Gott außer Dir, gepriesen seist Du, ich gehörte wahrlich zu '
        'den Unrechttuenden. Ich überlasse meine Angelegenheit Allah – Allah '
        'sieht Seine Diener wohl. Es gibt keine Macht und keine Kraft außer '
        'bei Allah, dem Erhabenen, dem Gewaltigen.',
    howOften: 'Die Quelle nennt keine feste Anzahl. Sie beschreibt das Gebet '
        'als Zusammenstellung der İsm-i Azam-Überlieferungen, das man mit '
        'jedem guten Anliegen (Niyet) lesen kann.\n'
        'Diyanet: „İsm-i Azam“ ist ein Name Allahs, kein eigenes Gebet; '
        'keine vorgeschriebene Zahl.\n'
        'Verbreitete Praxis: 3, 7, 11, 41 oder 111× – Brauch, nicht '
        'vorgeschrieben. Zähler steht auf 11.',
    source: 'Seyyid Muhammed Alevî el-Mâlikî, Ebvâbu\'l-ferac, S. 221 '
        '(abgedruckt in Lalegül, März 2017, S. 94–95)',
    target: 11,
  ),
];
