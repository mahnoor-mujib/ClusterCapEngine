// generate_configs.js
const fs = require('fs');
const path = require('path');

const CONFIG_DIR = path.join(__dirname, 'configs');
if (!fs.existsSync(CONFIG_DIR)) { fs.mkdirSync(CONFIG_DIR, { recursive: true }); }

const appsRegistry = [
  // --- SCHOLAR EDITIONS (1 - 8) ---
  {
    id: "v1", name: "Al-Bayan Academic Hub", tier: "Scholar", color: "0xFF004D40",
    surah: "Surah Al-Baqarah (Ayat 255 - Ayah al-Kursi)",
    arabic: "اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ",
    translation: "Allah! There is no deity except Him, the Ever-Living, the Sustainer of all existence.",
    meta: "Scholar Focus: Structural Metaphysics & Divine Attributes.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v2", name: "Noor-e-Hidayat Lexicon", tier: "Scholar", color: "0xFF4A148C",
    surah: "Surah Al-Imran (Ayat 191)",
    arabic: "الَّذِينَ يَذْكُرُونَ اللَّهَ قِيَامًا وَقُعُودًا وَعَلَىٰ جُنُوبِهِمْ وَيَتَفَكَّرُونَ",
    translation: "Jo kharray, baithay aur apni karwaton par Allah ko yaad kartay hain aur aasmaano aur zameen ki takhleeq mein ghor o fikr kartay hain.",
    meta: "Analytical Core: Scientific Reflection Paradigm.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v3", name: "Tafseer Command Center", tier: "Scholar", color: "0xFF3E2723",
    surah: "Surah An-Nisa (Ayat 135)",
    arabic: "يَا أَيُّهَا الَّذِينَ آمَنُوا كُونُوا قَوَّامِينَ بِالْقِسْطِ شُهَدَاءَ لِلَّهِ",
    translation: "O you who have believed, be persistently standing firm in justice, witnesses for Allah.",
    meta: "Legal Framework: Societal and Judicial Equity Statutes.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v4", name: "Al-Huda Hermeneutics", tier: "Scholar", color: "0xFF1A237E",
    surah: "Surah Al-Ma'idah (Ayat 32)",
    arabic: "مَنْ قَتَلَ نَفْسًا بِغَيْرِ نَفْسٍ أَوْ فَسَادٍ فِي الْأَرْضِ فَكَأَنَّمَا قَتَلَ النَّاسَ جَمِيعًا",
    translation: "Jis ne kisi insan ko bighair khoon ke badle ya zameen mein fasaad ke qatal kiya, us ne goya tamam insano ka qatal kar diya.",
    meta: "Bioethics Core: Sacred preservation of human consciousness.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v5", name: "Asr Exegesis System", tier: "Scholar", color: "0xFF01579B",
    surah: "Surah Al-An'am (Ayat 59)",
    arabic: "وَعِنْدَهُ مَفَاتِحُ الْغَيْبِ لَا يَعْلَمُهَا إِلَّا هُوَ ۚ وَيَعْلَمُ مَا فِي الْبَرِّ وَالْبَحْرِ",
    translation: "And with Him are the keys of the unseen; none knows them except Him.",
    meta: "Epistemology Matrix: Devotional documentation of divine omniscience.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v6", name: "Kalam Comparative Desk", tier: "Scholar", color: "0xFF006064",
    surah: "Surah Al-A'raf (Ayat 54)",
    arabic: "إِنَّ رَبَّكُمُ اللَّهُ الَّذِي خَلَقَ السَّمَاوَاتِ وَالْأَرْضَ فِي سِتَّةِ أَيَّامٍ",
    translation: "Yaqeenan tumhara Rab Allah hai jis ne aasmaano aur zameen ko sheh (6) dino mein paida kiya.",
    meta: "Cosmology Node: Temporal tracking of cosmic structuralization.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v7", name: "Furqan Structural Core", tier: "Scholar", color: "0xFF263238",
    surah: "Surah Al-Anfal (Ayat 20)",
    arabic: "يَا أَيُّهَا الَّذِينَ آمَنُوا أَطِيعُوا اللَّهَ وَرَسُولَهُ وَلَا تَوَلَّوْا عَنْهُ",
    translation: "O you who have believed, obey Allah and His Messenger and do not turn away from him.",
    meta: "Governance Rules: Foundational mechanics of strategic obedience.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },
  {
    id: "v8", name: "Hikmah Institutional Tool", tier: "Scholar", color: "0xFFB71C1C",
    surah: "Surah At-Tawbah (Ayat 119)",
    arabic: "يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَكُونُوا مَعَ الصَّادِقِينَ",
    translation: "Aay imaan walo! Allah se daro aur sacchon ke sath ho jao.",
    meta: "Sociological Directive: Group-level tracking of ethical fidelity.",
    actions: ["Search Context", "Compare Text", "Footnotes Panel"]
  },

  // --- MEDIA EDITIONS (9 - 16) ---
  {
    id: "v9", name: "Ar-Rahman Acoustic Stream", tier: "Media", color: "0xFF0D47A1",
    surah: "Surah Ar-Rahman (Ayat 13)",
    arabic: "فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ",
    translation: "Then which of the favors of your Lord will you doubt or deny?",
    meta: "Audio Channel: High Dynamic Range Acoustic Stream Active.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v10", name: "Yaseen Memorization Matrix", tier: "Media", color: "0xFF212121",
    surah: "Surah Yaseen (Ayat 1)",
    arabic: "يس * وَالْقُرْآنِ الْحَكِيمِ",
    translation: "Ya, Seen. By the wise Quran.",
    meta: "Hifz Protocol: Sectional loop cycles set to infinity.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v11", name: "Al-Mulk Protection Audio", tier: "Media", color: "0xFF1B5E20",
    surah: "Surah Al-Mulk (Ayat 2)",
    arabic: "الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا",
    translation: "He who created death and life to test you as to which of you is best in deed.",
    meta: "Bitrate Spec: 320kbps Studio Master Recitation Active.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v12", name: "Noor Waveform Player", tier: "Media", color: "0xFFE65100",
    surah: "Surah An-Noor (Ayat 35)",
    arabic: "اللَّهُ نُورُ السَّمَاوَاتِ وَالْأَرْضِ ۚ مَثَلُ نُورِهِ كَمِشْكَاةٍ فِيهَا مِصْبَاحٌ",
    translation: "Allah is the Light of the heavens and the earth.",
    meta: "Visual Sync: Real-time dynamic spectrum rendering active.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v13", name: "Kahf Broadcast Terminal", tier: "Media", color: "0xFF311B92",
    surah: "Surah Al-Kahf (Ayat 10)",
    arabic: "إِذْ أَوَى الْفِتْيَةُ إِلَى الْكَهْفِ فَقَالُوا رَبَّنَا آتِنَا مِنْ لَدُنْكَ رَحْمَةً",
    translation: "Jab un jawanon ne ghar mein panah li toh dua ki ke aay hamare Rab hamein apni taraf se rahmat ata farma.",
    meta: "Broadcast Protocol: Dynamic digital streaming arrays enabled.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v14", name: "Waqiah Sonic Suite", tier: "Media", color: "0xFF880E4F",
    surah: "Surah Al-Waqi'ah (Ayat 1 - 2)",
    arabic: "إِذَا وَقَعَتِ الْوَاقِعَةُ * لَيْسَ لِوَقْعَتِهَا كَاذِبَةٌ",
    translation: "When the Occurrence occurs, there is, at its occurrence, no denial.",
    meta: "Acoustic Spec: Immersive Spatial Rendering Active.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v15", name: "Sajdah Reflection Deck", tier: "Media", color: "0xFF00485C",
    surah: "Surah As-Sajdah (Ayat 15)",
    arabic: "إِنَّمَا يُؤْمِنُ بِآيَاتِنَا الَّذِينَ إِذَا ذُكِّرُوا بِهَا خَرُّوا سُجَّدًا",
    translation: "Humari aayaton par wahi log imaan latay hain jinhein jab un se naseehat ki jati hai toh woh sajde mein gir parhte hain.",
    meta: "Sajdah Intercept: Hardware trigger alerts user for physical prostration.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },
  {
    id: "v16", name: "Muzzammil Studio Stream", tier: "Media", color: "0xFF424242",
    surah: "Surah Al-Muzzammil (Ayat 8)",
    arabic: "وَاذْكُرِ اسْمَ رَبِّكَ وَتَبَتَّلْ إِلَيْهِ تَبْتِيلًا",
    translation: "And remember the name of your Lord and devote yourself to Him with complete devotion.",
    meta: "Vocal Layering: Isolated reciter channel playback optimization.",
    actions: ["Play Stream", "Loop Verse", "Speed 1.0x"]
  },

  // --- MINIMALIST EDITIONS (17 - 24) ---
  {
    id: "v17", name: "Al-Fatiha Micro-Reader", tier: "Minimalist", color: "0xFFF57F17",
    surah: "Surah Al-Fatiha (Ayat 5)",
    arabic: "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ",
    translation: "It is You we worship and You we ask for help.",
    meta: "Daily Verse Core Display Widget.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v18", name: "Ikhlas Absolute Monism", tier: "Minimalist", color: "0xFFD50000",
    surah: "Surah Al-Ikhlas (Ayat 1-2)",
    arabic: "قُلْ هُوَ اللَّهُ أَحَدٌ * اللَّهُ الصَّمَدُ",
    translation: "Aap keh dein Woh Allah ek hai. Allah be-niyaz hai.",
    meta: "Prism layout formatting with clean margins.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v19", name: "Asr Timekeeper Slate", tier: "Minimalist", color: "0xFF00C853",
    surah: "Surah Al-Asr (Ayat 1-3)",
    arabic: "وَالْعَصْرِ * إِنَّ الْإِنْسَانَ LAFE KHUSR",
    translation: "By time, indeed, mankind is in loss, except those who believe.",
    meta: "High-contrast clean ambient text viewport.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v20", name: "Kawthar Abundance Node", tier: "Minimalist", color: "0xFFAA00FF",
    surah: "Surah Al-Kawthar (Ayat 1)",
    arabic: "إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ",
    translation: "Yaqeenan Hum ne aap ko Kausar (khair-e-kaseer) ata farmayi.",
    meta: "Zero-clutter typographic asset framework.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v21", name: "Falaq Safeguard Pocket", tier: "Minimalist", color: "0xFFFF6D00",
    surah: "Surah Al-Falaq (Ayat 1)",
    arabic: "قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ",
    translation: "Say, 'I seek refuge in the Lord of daybreak.'",
    meta: "Subtle flat layout for evening reflection loops.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v22", name: "Nas Protection Slate", tier: "Minimalist", color: "0xFF00B8D4",
    surah: "Surah An-Nas (Ayat 1-3)",
    arabic: "قُلْ أَعُوذُ بِرَبِّ النَّاسِ * مَلِكِ النَّاسِ * إِلَٰهِ النَّاسِ",
    translation: "Aap keh dein main insano ke Rab, insano ke Badshah aur insano ke Ma'bood ki panah leta huun.",
    meta: "Tactile typography matrix for easy nighttime reading.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v23", name: "Quraish Structural Card", tier: "Minimalist", color: "0xFF64DD17",
    surah: "Surah Quraish (Ayat 4)",
    arabic: "الَّذِي أَطْعَمَهُمْ مِنْ جُوعٍ وَآمَنَهُمْ مِنْ خَوْفٍ",
    translation: "Who has fed them, saving them from hunger, and made them safe, saving them from fear.",
    meta: "Ultra-clean reading window configuration.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  },
  {
    id: "v24", name: "Tin Organic Element", tier: "Minimalist", color: "0xFF2962FF",
    surah: "Surah At-Tin (Ayat 4)",
    arabic: "لَقَدْ خَلَقْنَا الْإِنْسَانَ فِي أَحْسَنِ تَقْوِيمٍ",
    translation: "Hum ne insan ko behtareen saacht (structure) mein paida kiya hai.",
    meta: "Linear layout targeting high structural scalability.",
    actions: ["Focus Mode", "Copy Text", "Direct Share"]
  }
];

appsRegistry.forEach((app, i) => {
  fs.writeFileSync(
    path.join(CONFIG_DIR, `tenant_profile_${i + 1}.json`),
    JSON.stringify(app, null, 2)
  );
});
console.log("24 Distinct Verses and Custom Features Generated inside configs/");