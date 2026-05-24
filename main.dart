import 'package:flutter/material.dart';
import 'dart:html' as html; // Web architecture engine specs detection

void main() {
  runApp(const DynamicQuranApp());
}

class DynamicQuranApp extends StatefulWidget {
  const DynamicQuranApp({super.key});

  @override
  State<DynamicQuranApp> createState() => _DynamicQuranAppState();
}

class _DynamicQuranAppState extends State<DynamicQuranApp> {
  bool _isGlobalDarkMode = true;

  void toggleGlobalTheme() {
    setState(() {
      _isGlobalDarkMode = !_isGlobalDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClusterCap Engine', // Browser tab name updated
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: _isGlobalDarkMode ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: _isGlobalDarkMode
            ? const Color(0xFF0F172A)
            : const Color(0xFFF1F5F9),
      ),
      home: LaptopWorkspaceDashboard(
        isDarkMode: _isGlobalDarkMode,
        onThemeToggle: toggleGlobalTheme,
      ),
    );
  }
}

class LaptopWorkspaceDashboard extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const LaptopWorkspaceDashboard({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<LaptopWorkspaceDashboard> createState() =>
      _LaptopWorkspaceDashboardState();
}

class _LaptopWorkspaceDashboardState extends State<LaptopWorkspaceDashboard> {
  final List<Map<String, dynamic>> _dynamicAppsMatrix = [];
  Map<String, dynamic>? _selectedApp;

  int _maxDeviceCapacity = 24; // Safe default base state
  int? _selectedRangeValue; // Stores user selection choice

  final List<String> _tiersPool = ["Scholar", "Media", "Minimalist"];

  // Unique 24-Verse Matrix Core Data Array
  final List<Map<String, String>> _versesPool = [
    {
      "surah": "Surah Al-Baqarah (Ayat 255)",
      "arabic": "اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ",
      "translation":
          "Allah! There is no deity except Him, the Ever-Living, the Sustainer of all existence.",
      "meta": "Core Hub: Structural Metaphysics Framework."
    },
    {
      "surah": "Surah Al-Imran (Ayat 191)",
      "arabic":
          "الَّذِينَ يَذْكُرُونَ اللَّهَ قِيَامًا وَقُعُودًا وَعَلَىٰ جُنُوبِهِمْ",
      "translation":
          "Jo kharray, baithay aur apni karwaton par Allah ko yaad kartay hain.",
      "meta": "Analytical Matrix: Scientific Reflection Paradigm."
    },
    {
      "surah": "Surah An-Nisa (Ayat 135)",
      "arabic":
          "يَا أَيُّهَا الَّذِينَ آمَنُوا كُونُوا قَوَّامِينَ بِالْقِسْطِ",
      "translation":
          "O you who have believed, be persistently standing firm in justice.",
      "meta": "Legal Framework: Societal and Judicial Equity Statutes."
    },
    {
      "surah": "Surah Ar-Rahman (Ayat 13)",
      "arabic": "فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ",
      "translation":
          "Then which of the favors of your Lord will you doubt or deny?",
      "meta": "Audio Architecture: High Dynamic Range Acoustic Node."
    },
    {
      "surah": "Surah Al-Ikhlas (Ayat 1-2)",
      "arabic": "قُلْ هُوَ اللَّهُ أَحَدٌ * اللَّهُ الصَّمَدُ",
      "translation": "Aap keh dein Woh Allah ek hai. Allah be-niyaz hai.",
      "meta": "Prism Layout: Pure Monotheistic Absolute Slate."
    },
    {
      "surah": "Surah Al-Ma'idah (Ayat 32)",
      "arabic":
          "مَنْ قَتَلَ نَفْسًا بِغَيْرِ نَفْسٍ أَوْ فَسَادٍ فِي الْأَرْضِ",
      "translation":
          "Jis ne kisi ek jaan ko qatal kiya, us ne goya poori insaniyat ko qatal kiya.",
      "meta": "Bioethics Module: Sacred preservation of life statutes."
    },
    {
      "surah": "Surah Al-An'am (Ayat 59)",
      "arabic": "وَعِنْدَهُ مَفَاتِحُ الْغَيْبِ لَا يَعْلَمُهَا إِلَّا هُوَ",
      "translation":
          "And with Him are the keys of the unseen; none knows them except Him.",
      "meta": "Epistemology Protocol: Mapping of Omniscience Telemetry."
    },
    {
      "surah": "Surah Al-A'raf (Ayat 54)",
      "arabic":
          "إِنَّ رَبَّكُمُ اللَّهُ الَّذِي خَلَقَ السَّمَاوَاتِ وَالْأَرْضَ",
      "translation":
          "Yaqeenan tumhara Rab Allah hai jis ne aasmano aur zameen ko paida kiya.",
      "meta": "Cosmology Node: Space-time structural configurations."
    },
    {
      "surah": "Surah Al-Anfal (Ayat 20)",
      "arabic": "يَا أَيُّهَا الَّذِينَ آمَنُوا أَطِيعُوا اللَّهَ وَرَسُولَهُ",
      "translation": "O you who have believed, obey Allah and His Messenger.",
      "meta": "Strategic Executive Node: Foundation of legal authority."
    },
    {
      "surah": "Surah At-Tawbah (Ayat 119)",
      "arabic":
          "يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَكُونُوا mَعَ الصَّادِقِينَ",
      "translation":
          "Aay imaan walo! Allah se daro aur sacchon ke sath ho jao.",
      "meta": "Sociological Core: Group-level tracking of ethical fidelity."
    },
    {
      "surah": "Surah Yaseen (Ayat 1-2)",
      "arabic": "يس * وَالْقُرْآنِ الْحَكِيمِ",
      "translation": "Ya, Seen. By the wise Quran.",
      "meta": "Acoustic Stream: Heart-level recitation rendering matrix."
    },
    {
      "surah": "Surah Al-Mulk (Ayat 2)",
      "arabic":
          "الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا",
      "translation":
          "He who created death and life to test you as to which is best in deed.",
      "meta": "Existential Sandbox: High-fidelity runtime test engine."
    },
    {
      "surah": "Surah An-Noor (Ayat 35)",
      "arabic": "اللَّهُ نُورُ السَّمَاوَاتِ وَالْأَرْضِ",
      "translation": "Allah is the Light of the heavens and the earth.",
      "meta": "Illumination Engine: Photon spectrum visualization canvas."
    },
    {
      "surah": "Surah Al-Kahf (Ayat 10)",
      "arabic":
          "إِذْ أَوَى الْفِتْيَةُ إِلَى الْكَهْفِ فَقَالُوا رَبَّنَا آتِنَا مِنْ لَدُنْكَ رَحْمَةً",
      "translation":
          "Jab un jawanon ne ghaar mein panah li toh unhone Rehmat ki dua ki.",
      "meta": "Protection Desk: Sanctuary and resilience protocol overrides."
    },
    {
      "surah": "Surah Al-Waqi'ah (Ayat 1)",
      "arabic": "إِذَا وَقَعَتِ الْوَاقِعَةُ",
      "translation": "When the Occurrence occurs (The Inevitable Event).",
      "meta": "Temporal Threshold Monitor: Timeline termination simulator."
    },
    {
      "surah": "Surah As-Sajdah (Ayat 15)",
      "arabic":
          "إِنَّمَا يُؤْمِنُ بِآيَاتِنَا الَّذِينَ إِذَا ذُكِّرُوا بِهَا خَرُّوا سُجَّدًا",
      "translation":
          "Humari aayaton par wahi log imaan late hain jo sunte hi sajde mein girte hain.",
      "meta": "Hardware Intercept Switch: Physical prostration trigger arrays."
    },
    {
      "surah": "Surah Al-Muzzammil (Ayat 8)",
      "arabic": "وَاذْكُرِ اسْمَ رَبِّكَ وَتَبَتَّلْ إِلَيْهِ تَبْتِيلًا",
      "translation":
          "And remember the name of your Lord and devote yourself to Him completely.",
      "meta": "Isolation Channel: Deep ambient devotional focus slate."
    },
    {
      "surah": "Surah Al-Fatiha (Ayat 5)",
      "arabic": "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ",
      "translation": "It is You we worship and You we ask for help.",
      "meta": "Central Core Axis: Foundational alignment terminal."
    },
    {
      "surah": "Surah Al-Asr (Ayat 1-2)",
      "arabic": "وَالْعَصْرِ * إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ",
      "translation": "By time, indeed, mankind is in loss.",
      "meta": "Chronos Terminal: Dynamic tracking of temporal decay."
    },
    {
      "surah": "Surah Al-Kawthar (Ayat 1)",
      "arabic": "إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ",
      "translation":
          "Yaqeenan Hum ne aap ko Kausar (khair-e-kaseer) ata farmayi.",
      "meta": "Typographic Output Widget: Zero-clutter high abstraction layer."
    },
    {
      "surah": "Surah Al-Falaq (Ayat 1)",
      "arabic": "قُل * أَعُوذُ بِرَبِّ الْفَلَقِ",
      "translation": "Say, 'I seek refuge in the Lord of daybreak.'",
      "meta": "Defense Vector Alpha: External shielding filter layers."
    },
    {
      "surah": "Surah An-Nas (Ayat 1-2)",
      "arabic": "قُلْ أَعُوذُ بِرَبِّ النَّاسِ * مَلِكِ النَّاسِ",
      "translation":
          "Aap keh dein main insano ke Rab aur insano ke Badshah ki panah leta huun.",
      "meta": "Defense Vector Beta: Introspective threat mitigation slate."
    },
    {
      "surah": "Surah Quraish (Ayat 4)",
      "arabic": "الَّذِي أَطْعَمَهُمْ مِنْ جُوعٍ وَآمَنَهُمْ مِنْ خَوْفٍ",
      "translation":
          "Who has fed them against hunger and secured them against fear.",
      "meta": "Socio-Economic Dashboard: Structural security monitor."
    },
    {
      "surah": "Surah At-Tin (Ayat 4)",
      "arabic": "لَقَدْ خَلَقْنَا الْإِنْسَانَ فِي أَحْسَنِ تَقْوِيمٍ",
      "translation":
          "Hum ne insan ko behtareen saacht (structure) mein paida kiya hai.",
      "meta": "Anatomical Node: Biological perfection model."
    }
  ];

  final Map<String, List<String>> _actionsPool = {
    "Scholar": ["Search Context", "Compare Text", "Footnotes Panel"],
    "Media": ["Play Stream", "Loop Verse", "Speed 1.0x"],
    "Minimalist": ["Focus Mode", "Copy Text", "Direct Share"]
  };

  final List<String> _colorsPool = [
    "0xFF004D40",
    "0xFF4A148C",
    "0xFF3E2723",
    "0xFF1A237E",
    "0xFF01579B",
    "0xFF006064",
    "0xFFB71C1C",
    "0xFF0D47A1",
    "0xFF1B5E20",
    "0xFFE65100",
    "0xFFF57F17",
    "0xFFD50000"
  ];

  @override
  void initState() {
    super.initState();
    _calculateDeviceCapabilities();
  }

  void _calculateDeviceCapabilities() {
    int cores = html.window.navigator.hardwareConcurrency ?? 4;
    if (cores >= 8) {
      _maxDeviceCapacity = 24;
    } else if (cores >= 4) {
      _maxDeviceCapacity = 12;
    } else {
      _maxDeviceCapacity = 6;
    }
  }

  void _generateApplications(int count) {
    setState(() {
      _dynamicAppsMatrix.clear();

      for (int i = 0; i < count; i++) {
        final tier = _tiersPool[i % _tiersPool.length];
        final verse = _versesPool[i % _versesPool.length];
        final color = _colorsPool[i % _colorsPool.length];
        final appIndex = i + 1;

        _dynamicAppsMatrix.add({
          "id": "v$appIndex",
          "name": "${verse['surah']!.split(' ')[1]} Utility V$appIndex",
          "tier": tier,
          "color": color,
          "surah": verse["surah"],
          "arabic": verse["arabic"],
          "translation": verse["translation"],
          "meta": verse["meta"],
          "actions": _actionsPool[tier]
        });
      }

      _selectedApp =
          _dynamicAppsMatrix.isNotEmpty ? _dynamicAppsMatrix[0] : null;
    });
  }

  void _clearWorkspace() {
    setState(() {
      _dynamicAppsMatrix.clear();
      _selectedApp = null;
      _selectedRangeValue = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final panelColor =
        widget.isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;

    return Scaffold(
      body: Row(
        children: [
          // LEFT CONTROL WORKSPACE
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '⚡ CLUSTERCAP ENGINE', // Dashboard Title Updated
                            style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 22),
                          ),
                          Text(
                            'Device Cluster Capacity Status: Verified Max Cap at $_maxDeviceCapacity Concurrent App Nodes.',
                            style: const TextStyle(
                                color: Colors.teal,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: widget.onThemeToggle,
                        icon: Icon(
                          widget.isDarkMode
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                          color:
                              widget.isDarkMode ? Colors.amber : Colors.indigo,
                        ),
                        iconSize: 28,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: panelColor,
                      borderRadius: BorderRadius.circular(12),
                      border:
                          Border.all(color: Colors.blueGrey.withOpacity(0.15)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select App Range Matrix (1 to $_maxDeviceCapacity):',
                                style: TextStyle(
                                    color: textColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              DropdownButtonFormField<int>(
                                value: _selectedRangeValue,
                                dropdownColor: panelColor,
                                style: TextStyle(color: textColor),
                                hint: const Text(
                                    'Choose execution scale factor...',
                                    style: TextStyle(
                                        color: Colors.blueGrey, fontSize: 13)),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  filled: true,
                                  fillColor: widget.isDarkMode
                                      ? const Color(0xFF0F172A)
                                      : const Color(0xFFF8FAFC),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide.none),
                                ),
                                items: List.generate(_maxDeviceCapacity,
                                    (index) => index + 1).map((int value) {
                                  return DropdownMenuItem<int>(
                                    value: value,
                                    child: Text('$value Apps Cluster Execution',
                                        style: const TextStyle(fontSize: 13)),
                                  );
                                }).toList(),
                                onChanged: (newVal) {
                                  setState(() {
                                    _selectedRangeValue = newVal;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: ElevatedButton.icon(
                            onPressed: _selectedRangeValue == null
                                ? null
                                : () =>
                                    _generateApplications(_selectedRangeValue!),
                            icon: const Icon(Icons.dns_rounded, size: 16),
                            label: const Text('Deploy Cluster'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal[600],
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 18),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: ElevatedButton.icon(
                            onPressed: _clearWorkspace,
                            icon: const Icon(Icons.clear_all_rounded, size: 16),
                            label: const Text('Clear Cluster'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 18),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: _dynamicAppsMatrix.isEmpty
                        ? const Center(
                            child: Text(
                              'Select a computational threshold size from the menu above to map elements.',
                              style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 13,
                                  fontStyle: FontStyle.italic),
                            ),
                          )
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 1.35,
                            ),
                            itemCount: _dynamicAppsMatrix.length,
                            itemBuilder: (context, index) {
                              final app = _dynamicAppsMatrix[index];
                              final Color appColor =
                                  Color(int.parse(app['color']));
                              final isSelected =
                                  _selectedApp?['id'] == app['id'];

                              return InkWell(
                                onTap: () => setState(() => _selectedApp = app),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? appColor.withOpacity(0.15)
                                        : panelColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? appColor
                                          : Colors.blueGrey.withOpacity(0.2),
                                      width: isSelected ? 2.5 : 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                                color: appColor,
                                                borderRadius:
                                                    BorderRadius.circular(4)),
                                            child: Text(app['tier'],
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ),
                                          Text('#${app['id']}',
                                              style: const TextStyle(
                                                  color: Colors.blueGrey,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(app['name'],
                                          style: TextStyle(
                                              color: textColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis),
                                      const SizedBox(height: 2),
                                      Text(app['surah'],
                                          style: const TextStyle(
                                              color: Colors.grey, fontSize: 10),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),

          // RIGHT DEVICE SIMULATOR SCREEN
          Expanded(
            flex: 2,
            child: Container(
              color: widget.isDarkMode
                  ? const Color(0xFF030712)
                  : const Color(0xFFCBD5E1),
              child: Center(
                child: _selectedApp == null
                    ? const Text('Select a simulated instance block',
                        style: TextStyle(color: Colors.blueGrey))
                    : AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 350,
                        height: 700,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                                color: Color(int.parse(_selectedApp!['color']))
                                    .withOpacity(0.35),
                                blurRadius: 40)
                          ],
                          border: Border.all(
                              color: widget.isDarkMode
                                  ? const Color(0xFF334155)
                                  : Colors.white,
                              width: 10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: SimulatedAppCore(
                              profile: _selectedApp!,
                              isGlobalDarkMode: widget.isDarkMode),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SimulatedAppCore extends StatelessWidget {
  final Map<String, dynamic> profile;
  final bool isGlobalDarkMode;

  const SimulatedAppCore(
      {super.key, required this.profile, required this.isGlobalDarkMode});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Color(int.parse(profile['color']));
    final String tier = profile['tier'];
    final List<String> actions = List<String>.from(profile['actions']);

    final isScholar = tier == "Scholar";
    final isMedia = tier == "Media";
    final isMinimalist = tier == "Minimalist";

    Color scaffoldBg;
    if (isMinimalist) {
      scaffoldBg = isGlobalDarkMode ? const Color(0xFF1E293B) : Colors.white;
    } else if (isMedia) {
      scaffoldBg =
          isGlobalDarkMode ? const Color(0xFF0F172A) : const Color(0xFF334155);
    } else {
      scaffoldBg =
          isGlobalDarkMode ? const Color(0xFF111827) : const Color(0xFFFAFAFA);
    }

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(profile['name'],
            style: TextStyle(
                color: (isMinimalist && !isGlobalDarkMode)
                    ? Colors.black87
                    : Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold)),
        backgroundColor:
            (isMinimalist && !isGlobalDarkMode) ? Colors.white : primaryColor,
        centerTitle: true,
        elevation: isMinimalist ? 0 : 4,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(profile['surah'],
                style: TextStyle(
                    color: isMinimalist
                        ? (isGlobalDarkMode
                            ? Colors.blueGrey[200]
                            : Colors.grey[700])
                        : (isMedia ? Colors.amberAccent : primaryColor),
                    fontWeight: FontWeight.bold,
                    fontSize: 13)),
            const SizedBox(height: 14),
            Expanded(
              child: Card(
                color: (isMedia || isGlobalDarkMode)
                    ? const Color(0xFF1F2937)
                    : Colors.white,
                elevation: isScholar ? 8 : (isMedia ? 2 : 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                      isMinimalist ? 6 : (isMedia ? 16 : 24)),
                  side: isMinimalist
                      ? BorderSide(
                          color: Colors.blueGrey.withOpacity(0.3), width: 1)
                      : BorderSide.none,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(profile['arabic'],
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                fontSize: isScholar ? 28 : 22,
                                fontWeight: FontWeight.bold,
                                height: 1.9,
                                color: (isMedia || isGlobalDarkMode)
                                    ? Colors.white
                                    : Colors.black87)),
                        const Divider(height: 24, color: Colors.black12),
                        Text(profile['translation'],
                            style: TextStyle(
                                fontSize: 13,
                                color: (isMedia || isGlobalDarkMode)
                                    ? Colors.blueGrey[200]
                                    : const Color(0xFF121212),
                                fontStyle: isMinimalist
                                    ? FontStyle.italic
                                    : FontStyle.normal)),
                        const SizedBox(height: 16),
                        Text(profile['meta'],
                            style: TextStyle(
                                fontSize: 10,
                                color: isMedia
                                    ? Colors.blueGrey[300]
                                    : Colors.grey[500])),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: actions.map((btnName) {
                IconData icon = Icons.rocket_launch_rounded;
                if (btnName.contains("Search"))
                  icon = Icons.manage_search_rounded;
                if (btnName.contains("Compare")) icon = Icons.balance_rounded;
                if (btnName.contains("Footnotes"))
                  icon = Icons.assignment_rounded;
                if (btnName.contains("Play"))
                  icon = Icons.play_circle_fill_rounded;
                if (btnName.contains("Loop"))
                  icon = Icons.all_inclusive_rounded;
                if (btnName.contains("Speed")) icon = Icons.speed_rounded;
                if (btnName.contains("Focus"))
                  icon = Icons.visibility_off_rounded;
                if (btnName.contains("Copy")) icon = Icons.content_copy_rounded;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(icon,
                          size: 16,
                          color: (isMinimalist && !isGlobalDarkMode)
                              ? primaryColor
                              : Colors.white),
                      label: Text(btnName,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (isMinimalist && !isGlobalDarkMode)
                            ? Colors.grey[100]
                            : primaryColor,
                        foregroundColor: (isMinimalist && !isGlobalDarkMode)
                            ? Colors.black87
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
