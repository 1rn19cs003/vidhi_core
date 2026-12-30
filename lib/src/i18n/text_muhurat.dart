/// The daily muhurat banner in the customer app. (Hindi, Kannada)
const muhuratTexts = <String, (String, String)>{
  'MUHURAT · {0}': ('मुहूर्त · {0}', 'ಮುಹೂರ್ತ · {0}'),
  '{0} · Tap for details →': ('{0} · देखें →', '{0} · ನೋಡಿ →'),
  'Significance & Overview': ('महत्व', 'ಮಹತ್ವ'),
  'Benefits of This Occasion': ('इस समय के लाभ', 'ಈ ಸಮಯದ ಪ್ರಯೋಜನಗಳು'),
  'What You Should Do': ('क्या करें', 'ಏನು ಮಾಡಬೇಕು'),
  'How to Make It Better': ('और अच्छा कैसे करें', 'ಇನ್ನೂ ಉತ್ತಮಗೊಳಿಸುವುದು ಹೇಗೆ'),
  'Got It': ('ठीक है', 'ಸರಿ'),
  'Ravivara': ('रविवार', 'ಭಾನುವಾರ'),
  'Somavara': ('सोमवार', 'ಸೋಮವಾರ'),
  'Mangalavara': ('मंगलवार', 'ಮಂಗಳವಾರ'),
  'Budhavara': ('बुधवार', 'ಬುಧವಾರ'),
  'Guruvara': ('गुरुवार', 'ಗುರುವಾರ'),
  'Shukravara': ('शुक्रवार', 'ಶುಕ್ರವಾರ'),
  'Shanivara': ('शनिवार', 'ಶನಿವಾರ'),

  // 4 to 6 AM
  'BRAHMA MUHURAT': ('ब्रह्म मुहूर्त', 'ಬ್ರಾಹ್ಮೀ ಮುಹೂರ್ತ'),
  'Brahma Muhurat · Meditation & Sankalp': (
    'ब्रह्म मुहूर्त · ध्यान और संकल्प',
    'ಬ್ರಾಹ್ಮೀ ಮುಹೂರ್ತ · ಧ್ಯಾನ ಮತ್ತು ಸಂಕಲ್ಪ',
  ),
  'The sacred pre-dawn window when sattvic energy peaks, ideal for clarity, mantra japa, and setting spiritual intentions.': (
    'सूर्योदय से पहले का पवित्र समय, जब सात्विक ऊर्जा सबसे अधिक होती है। ध्यान, मंत्र जप और संकल्प के लिए उत्तम।',
    'ಸೂರ್ಯೋದಯಕ್ಕೆ ಮುಂಚಿನ ಪವಿತ್ರ ಸಮಯ, ಸಾತ್ವಿಕ ಶಕ್ತಿ ಹೆಚ್ಚಿರುತ್ತದೆ. ಧ್ಯಾನ, ಮಂತ್ರ ಜಪ ಮತ್ತು ಸಂಕಲ್ಪಕ್ಕೆ ಉತ್ತಮ.',
  ),
  'Heightened mental calmness and focus throughout the day': (
    'दिन भर मन शांत और एकाग्र रहता है',
    'ದಿನವಿಡೀ ಮನಸ್ಸು ಶಾಂತ ಮತ್ತು ಏಕಾಗ್ರವಾಗಿರುತ್ತದೆ',
  ),
  'Supports deeper meditation, pranayama, and Gayatri mantra japa': (
    'गहरे ध्यान, प्राणायाम और गायत्री मंत्र जप में सहायक',
    'ಆಳವಾದ ಧ್ಯಾನ, ಪ್ರಾಣಾಯಾಮ ಮತ್ತು ಗಾಯತ್ರಿ ಮಂತ್ರ ಜಪಕ್ಕೆ ಸಹಾಯಕ',
  ),
  'Auspicious for beginning new studies or spiritual disciplines': (
    'नई पढ़ाई या साधना शुरू करने के लिए शुभ',
    'ಹೊಸ ಅಧ್ಯಯನ ಅಥವಾ ಸಾಧನೆ ಆರಂಭಿಸಲು ಶುಭ',
  ),
  'Wake before sunrise, bathe, and light a pure ghee diya': (
    'सूर्योदय से पहले उठें, स्नान करें और घी का दीया जलाएँ',
    'ಸೂರ್ಯೋದಯಕ್ಕೆ ಮೊದಲು ಎದ್ದು, ಸ್ನಾನ ಮಾಡಿ, ತುಪ್ಪದ ದೀಪ ಹಚ್ಚಿ',
  ),
  'Chant Gayatri Mantra or Ishta Devata stotra quietly': (
    'गायत्री मंत्र या इष्ट देवता का स्तोत्र शांति से पढ़ें',
    'ಗಾಯತ್ರಿ ಮಂತ್ರ ಅಥವಾ ಇಷ್ಟ ದೇವತೆಯ ಸ್ತೋತ್ರ ಶಾಂತವಾಗಿ ಪಠಿಸಿ',
  ),
  'Take a positive Sankalp for family wellbeing': (
    'परिवार की भलाई का संकल्प लें',
    'ಕುಟುಂಬದ ಒಳಿತಿಗಾಗಿ ಸಂಕಲ್ಪ ಮಾಡಿ',
  ),
  'Keep your puja space clutter-free and face East or North': (
    'पूजा की जगह साफ़ रखें और पूर्व या उत्तर की ओर मुख करें',
    'ಪೂಜಾ ಸ್ಥಳ ಸ್ವಚ್ಛವಾಗಿಡಿ, ಪೂರ್ವ ಅಥವಾ ಉತ್ತರಕ್ಕೆ ಮುಖ ಮಾಡಿ',
  ),
  'Offer fresh tulsi water or Panchamrit after prayers': (
    'पूजा के बाद तुलसी जल या पंचामृत चढ़ाएँ',
    'ಪೂಜೆಯ ನಂತರ ತುಳಸಿ ನೀರು ಅಥವಾ ಪಂಚಾಮೃತ ಅರ್ಪಿಸಿ',
  ),

  // 6 to 9 AM
  'PRATAH KAAL': ('प्रातः काल', 'ಪ್ರಾತಃಕಾಲ'),
  'Pratah Shubh · Griha & Ganesh Puja': (
    'प्रातः शुभ · गृह और गणेश पूजा',
    'ಪ್ರಾತಃ ಶುಭ · ಗೃಹ ಮತ್ತು ಗಣೇಶ ಪೂಜೆ',
  ),
  'Fresh morning sunlight brings vibrant prana for Griha Puja, Surya Arghya, and welcoming auspiciousness into the home.': (
    'सुबह की धूप नई ऊर्जा लाती है। गृह पूजा, सूर्य अर्घ्य और घर में शुभता के स्वागत का समय।',
    'ಬೆಳಗಿನ ಸೂರ್ಯನ ಬೆಳಕು ಹೊಸ ಚೈತನ್ಯ ತರುತ್ತದೆ. ಗೃಹ ಪೂಜೆ, ಸೂರ್ಯ ಅರ್ಘ್ಯ ಮತ್ತು ಮನೆಗೆ ಶುಭ ಸ್ವಾಗತಿಸುವ ಸಮಯ.',
  ),
  'Removes obstacles and invites positive household harmony': (
    'बाधाएँ दूर होती हैं और घर में सुख-शांति आती है',
    'ಅಡೆತಡೆಗಳು ದೂರವಾಗಿ ಮನೆಯಲ್ಲಿ ಸಾಮರಸ್ಯ ಬರುತ್ತದೆ',
  ),
  'Ideal for Surya Arghya, Ganesh Vandana, and Kalash Sthapana': (
    'सूर्य अर्घ्य, गणेश वंदना और कलश स्थापना के लिए उत्तम',
    'ಸೂರ್ಯ ಅರ್ಘ್ಯ, ಗಣೇಶ ವಂದನೆ ಮತ್ತು ಕಲಶ ಸ್ಥಾಪನೆಗೆ ಉತ್ತಮ',
  ),
  'Energizes family members for work and study': (
    'काम और पढ़ाई के लिए परिवार को ऊर्जा मिलती है',
    'ಕೆಲಸ ಮತ್ತು ಓದಿಗೆ ಕುಟುಂಬಕ್ಕೆ ಚೈತನ್ಯ ಸಿಗುತ್ತದೆ',
  ),
  'Offer water (Arghya) to the rising Sun in a copper vessel': (
    'ताँबे के लोटे से उगते सूर्य को अर्घ्य दें',
    'ತಾಮ್ರದ ಪಾತ್ರೆಯಿಂದ ಉದಯಿಸುವ ಸೂರ್ಯನಿಗೆ ಅರ್ಘ್ಯ ನೀಡಿ',
  ),
  'Perform daily Ganesh or Ishta Devata aarti with incense': (
    'धूप के साथ गणेश जी या इष्ट देवता की आरती करें',
    'ಧೂಪದೊಂದಿಗೆ ಗಣೇಶ ಅಥವಾ ಇಷ್ಟ ದೇವತೆಯ ಆರತಿ ಮಾಡಿ',
  ),
  'Book a Panditji for Griha Shanti or Satyanarayan Puja': (
    'गृह शांति या सत्यनारायण पूजा के लिए पंडितजी बुक करें',
    'ಗೃಹ ಶಾಂತಿ ಅಥವಾ ಸತ್ಯನಾರಾಯಣ ಪೂಜೆಗೆ ಪಂಡಿತರನ್ನು ಬುಕ್ ಮಾಡಿ',
  ),
  'Use fresh flowers, haldi-kumkum, and clean cotton wicks': (
    'ताज़े फूल, हल्दी-कुमकुम और साफ़ रुई की बत्ती लें',
    'ತಾಜಾ ಹೂವು, ಅರಿಶಿನ-ಕುಂಕುಮ ಮತ್ತು ಶುದ್ಧ ಹತ್ತಿ ಬತ್ತಿ ಬಳಸಿ',
  ),
  'Share prasad with family and elders before breakfast': (
    'नाश्ते से पहले परिवार और बड़ों को प्रसाद दें',
    'ಉಪಾಹಾರಕ್ಕೆ ಮೊದಲು ಕುಟುಂಬ ಮತ್ತು ಹಿರಿಯರಿಗೆ ಪ್ರಸಾದ ಹಂಚಿ',
  ),

  // 9 AM to noon
  'PURVAHNA': ('पूर्वाह्न', 'ಪೂರ್ವಾಹ್ನ'),
  'Purvahna · Vastu & Prosperity Rituals': (
    'पूर्वाह्न · वास्तु और समृद्धि पूजा',
    'ಪೂರ್ವಾಹ್ನ · ವಾಸ್ತು ಮತ್ತು ಸಮೃದ್ಧಿ ಪೂಜೆ',
  ),
  'Active mid-morning period suited for Griha Pravesh, Vastu Shanti, office openings, and family Satyanarayan Katha.': (
    'गृह प्रवेश, वास्तु शांति, ऑफ़िस के शुभारंभ और सत्यनारायण कथा के लिए अच्छा समय।',
    'ಗೃಹ ಪ್ರವೇಶ, ವಾಸ್ತು ಶಾಂತಿ, ಕಚೇರಿ ಪ್ರಾರಂಭ ಮತ್ತು ಸತ್ಯನಾರಾಯಣ ಕಥೆಗೆ ಸೂಕ್ತ ಸಮಯ.',
  ),
  'Supports steady growth in career, home, and new ventures': (
    'काम, घर और नए कारोबार में बढ़त के लिए शुभ',
    'ವೃತ್ತಿ, ಮನೆ ಮತ್ತು ಹೊಸ ಉದ್ಯಮದ ಬೆಳವಣಿಗೆಗೆ ಶುಭ',
  ),
  'Harmonizes Vastu energies of living and workspaces': (
    'घर और दफ़्तर के वास्तु में संतुलन लाता है',
    'ಮನೆ ಮತ್ತು ಕಚೇರಿಯ ವಾಸ್ತುವಿಗೆ ಸಮತೋಲನ ತರುತ್ತದೆ',
  ),
  'Ideal window for full-length Vedic hawan and katha': (
    'पूरे वैदिक हवन और कथा के लिए उत्तम समय',
    'ಪೂರ್ಣ ವೈದಿಕ ಹೋಮ ಮತ್ತು ಕಥೆಗೆ ಉತ್ತಮ ಸಮಯ',
  ),
  'Welcome guests and elders with tilak and sandalwood': (
    'मेहमानों और बड़ों का तिलक और चंदन से स्वागत करें',
    'ಅತಿಥಿಗಳು ಮತ್ತು ಹಿರಿಯರನ್ನು ತಿಲಕ, ಚಂದನದಿಂದ ಸ್ವಾಗತಿಸಿ',
  ),
  'Perform Sankalp and Navagraha or Satyanarayan Katha': (
    'संकल्प लेकर नवग्रह पूजा या सत्यनारायण कथा करें',
    'ಸಂಕಲ್ಪ ಮಾಡಿ ನವಗ್ರಹ ಪೂಜೆ ಅಥವಾ ಸತ್ಯನಾರಾಯಣ ಕಥೆ ಮಾಡಿ',
  ),
  'Keep Kalash, mango leaves, and coconut ready': (
    'कलश, आम के पत्ते और नारियल तैयार रखें',
    'ಕಲಶ, ಮಾವಿನ ಎಲೆ ಮತ್ತು ತೆಂಗಿನಕಾಯಿ ಸಿದ್ಧವಾಗಿಡಿ',
  ),
  'Arrange pure cow ghee and fresh seasonal fruits for bhog': (
    'भोग के लिए गाय का घी और मौसमी फल रखें',
    'ನೈವೇದ್ಯಕ್ಕೆ ಹಸುವಿನ ತುಪ್ಪ ಮತ್ತು ಋತುವಿನ ಹಣ್ಣು ಇಡಿ',
  ),
  'Practice charity (Anna Daan) after purnahuti': (
    'पूर्णाहुति के बाद अन्न दान करें',
    'ಪೂರ್ಣಾಹುತಿಯ ನಂತರ ಅನ್ನದಾನ ಮಾಡಿ',
  ),

  // Noon to 4 PM
  'MADHYAHNA': ('मध्याह्न', 'ಮಧ್ಯಾಹ್ನ'),
  'Abhijit & Madhyahna · Success Muhurat': (
    'अभिजित और मध्याह्न · सफलता का मुहूर्त',
    'ಅಭಿಜಿತ್ ಮತ್ತು ಮಧ್ಯಾಹ್ನ · ಯಶಸ್ಸಿನ ಮುಹೂರ್ತ',
  ),
  'Midday solar peak including Abhijit Muhurat, traditionally revered for victory, clarity, and completing important commitments.': (
    'दोपहर का समय, जिसमें अभिजित मुहूर्त आता है। विजय और ज़रूरी काम पूरे करने के लिए शुभ माना जाता है।',
    'ಅಭಿಜಿತ್ ಮುಹೂರ್ತ ಇರುವ ಮಧ್ಯಾಹ್ನದ ಸಮಯ. ವಿಜಯ ಮತ್ತು ಮುಖ್ಯ ಕೆಲಸ ಪೂರ್ಣಗೊಳಿಸಲು ಶುಭವೆಂದು ನಂಬಿಕೆ.',
  ),
  'Neutralizes minor planetary doshas for urgent auspicious tasks': (
    'ज़रूरी शुभ काम के लिए छोटे ग्रह दोष शांत माने जाते हैं',
    'ತುರ್ತು ಶುಭ ಕಾರ್ಯಗಳಿಗೆ ಸಣ್ಣ ಗ್ರಹ ದೋಷ ಶಾಂತವಾಗುತ್ತದೆ ಎಂಬ ನಂಬಿಕೆ',
  ),
  'Brings confidence and completion to pending family rituals': (
    'रुकी हुई पारिवारिक पूजा पूरी करने का अच्छा समय',
    'ಬಾಕಿ ಇರುವ ಕುಟುಂಬದ ಪೂಜೆ ಪೂರ್ಣಗೊಳಿಸಲು ಒಳ್ಳೆಯ ಸಮಯ',
  ),
  'Suitable for Vishnu Sahasranama and Pitru remembrance': (
    'विष्णु सहस्रनाम और पितरों के स्मरण के लिए उचित',
    'ವಿಷ್ಣು ಸಹಸ್ರನಾಮ ಮತ್ತು ಪಿತೃ ಸ್ಮರಣೆಗೆ ಸೂಕ್ತ',
  ),
  'Offer satvik naivedya at noon before lunch': (
    'भोजन से पहले सात्विक नैवेद्य चढ़ाएँ',
    'ಊಟಕ್ಕೆ ಮೊದಲು ಸಾತ್ವಿಕ ನೈವೇದ್ಯ ಅರ್ಪಿಸಿ',
  ),
  'Recite Vishnu Sahasranama or Aditya Hridayam': (
    'विष्णु सहस्रनाम या आदित्य हृदय पढ़ें',
    'ವಿಷ್ಣು ಸಹಸ್ರನಾಮ ಅಥವಾ ಆದಿತ್ಯ ಹೃದಯ ಪಠಿಸಿ',
  ),
  'Donate food or water to those in need': (
    'ज़रूरतमंद को भोजन या पानी दें',
    'ಅಗತ್ಯ ಇರುವವರಿಗೆ ಆಹಾರ ಅಥವಾ ನೀರು ನೀಡಿ',
  ),
  'Avoid tamasic foods prior to the ritual': (
    'पूजा से पहले तामसिक भोजन न करें',
    'ಪೂಜೆಗೆ ಮೊದಲು ತಾಮಸಿಕ ಆಹಾರ ಬೇಡ',
  ),
  'Express gratitude to parents, teachers, and ancestors': (
    'माता-पिता, गुरु और पूर्वजों का आभार मानें',
    'ತಂದೆ-ತಾಯಿ, ಗುರುಗಳು ಮತ್ತು ಪೂರ್ವಜರಿಗೆ ಕೃತಜ್ಞತೆ ತಿಳಿಸಿ',
  ),

  // 4 to 7 PM
  'SAYANKAL': ('सायंकाल', 'ಸಾಯಂಕಾಲ'),
  'Sayankal · Sandhya Aarti & Abhishek': (
    'सायंकाल · संध्या आरती और अभिषेक',
    'ಸಾಯಂಕಾಲ · ಸಂಧ್ಯಾ ಆರತಿ ಮತ್ತು ಅಭಿಷೇಕ',
  ),
  'Twilight transition between day and night—sacred for Shiva Abhishek, Rudrabhishek, and evening Sandhya Aarti.': (
    'दिन और रात के मिलन का समय। शिव अभिषेक, रुद्राभिषेक और संध्या आरती के लिए पवित्र।',
    'ಹಗಲು ಮತ್ತು ರಾತ್ರಿ ಸೇರುವ ಸಮಯ. ಶಿವ ಅಭಿಷೇಕ, ರುದ್ರಾಭಿಷೇಕ ಮತ್ತು ಸಂಧ್ಯಾ ಆರತಿಗೆ ಪವಿತ್ರ.',
  ),
  'Calms stress and transitions the home into peaceful evening energy': (
    'तनाव घटता है और घर में शाम की शांति आती है',
    'ಒತ್ತಡ ಕಡಿಮೆಯಾಗಿ ಮನೆಯಲ್ಲಿ ಸಂಜೆಯ ಶಾಂತಿ ಬರುತ್ತದೆ',
  ),
  'Highly auspicious for Pradosh, Shiva, and Devi worship': (
    'प्रदोष, शिव और देवी पूजा के लिए बहुत शुभ',
    'ಪ್ರದೋಷ, ಶಿವ ಮತ್ತು ದೇವಿ ಪೂಜೆಗೆ ಬಹಳ ಶುಭ',
  ),
  'Unites the entire family for collective evening prayer': (
    'पूरा परिवार साथ में शाम की प्रार्थना करता है',
    'ಇಡೀ ಕುಟುಂಬ ಒಟ್ಟಾಗಿ ಸಂಜೆ ಪ್ರಾರ್ಥಿಸುತ್ತದೆ',
  ),
  'Light a diya at the main entrance and tulsi plant': (
    'मुख्य दरवाज़े और तुलसी के पास दीया जलाएँ',
    'ಮುಖ್ಯ ಬಾಗಿಲು ಮತ್ತು ತುಳಸಿ ಬಳಿ ದೀಪ ಹಚ್ಚಿ',
  ),
  'Perform Shiva Abhishek or evening Hanuman Chalisa': (
    'शिव अभिषेक या हनुमान चालीसा करें',
    'ಶಿವ ಅಭಿಷೇಕ ಅಥವಾ ಹನುಮಾನ್ ಚಾಲೀಸಾ ಮಾಡಿ',
  ),
  'Burn camphor and dhoop to purify the home atmosphere': (
    'घर की शुद्धि के लिए कपूर और धूप जलाएँ',
    'ಮನೆಯ ಶುದ್ಧಿಗಾಗಿ ಕರ್ಪೂರ ಮತ್ತು ಧೂಪ ಹಚ್ಚಿ',
  ),
  'Ring the puja bell gently during Sandhya Aarti': (
    'संध्या आरती में धीरे से घंटी बजाएँ',
    'ಸಂಧ್ಯಾ ಆರತಿಯಲ್ಲಿ ಮೆಲ್ಲಗೆ ಗಂಟೆ ಬಾರಿಸಿ',
  ),
  'Keep screens muted for 15 minutes during family prayer': (
    'प्रार्थना के समय 15 मिनट फ़ोन और टीवी बंद रखें',
    'ಪ್ರಾರ್ಥನೆ ಸಮಯದಲ್ಲಿ 15 ನಿಮಿಷ ಫೋನ್ ಮತ್ತು ಟಿವಿ ಆಫ್ ಮಾಡಿ',
  ),

  // 7 to 10 PM
  'PRADOSH RATRI': ('प्रदोष रात्रि', 'ಪ್ರದೋಷ ರಾತ್ರಿ'),
  'Pradosh & Ratri · Katha & Bhajan': (
    'प्रदोष और रात्रि · कथा और भजन',
    'ಪ್ರದೋಷ ಮತ್ತು ರಾತ್ರಿ · ಕಥೆ ಮತ್ತು ಭಜನೆ',
  ),
  'Serene evening hours ideal for Satyanarayan Katha, Bhajan Sandhya, Lakshmi Aarti, and peaceful family reflection.': (
    'शाम का शांत समय। सत्यनारायण कथा, भजन संध्या और लक्ष्मी आरती के लिए उत्तम।',
    'ಸಂಜೆಯ ಪ್ರಶಾಂತ ಸಮಯ. ಸತ್ಯನಾರಾಯಣ ಕಥೆ, ಭಜನೆ ಮತ್ತು ಲಕ್ಷ್ಮಿ ಆರತಿಗೆ ಉತ್ತಮ.',
  ),
  'Deepens devotion through katha listening and kirtan': (
    'कथा और कीर्तन से भक्ति गहरी होती है',
    'ಕಥೆ ಮತ್ತು ಕೀರ್ತನೆಯಿಂದ ಭಕ್ತಿ ಹೆಚ್ಚುತ್ತದೆ',
  ),
  'Invites peace, gratitude, and restful sleep': (
    'शांति, आभार और अच्छी नींद मिलती है',
    'ಶಾಂತಿ, ಕೃತಜ್ಞತೆ ಮತ್ತು ಒಳ್ಳೆಯ ನಿದ್ರೆ ಸಿಗುತ್ತದೆ',
  ),
  'Convenient for working families to gather together': (
    'नौकरी वाले परिवारों के लिए साथ बैठने का आसान समय',
    'ಕೆಲಸಕ್ಕೆ ಹೋಗುವ ಕುಟುಂಬಗಳು ಒಟ್ಟಾಗಲು ಅನುಕೂಲ',
  ),
  'Host evening Satyanarayan Katha or Sundarkand Path': (
    'शाम को सत्यनारायण कथा या सुंदरकांड पाठ रखें',
    'ಸಂಜೆ ಸತ್ಯನಾರಾಯಣ ಕಥೆ ಅಥವಾ ಸುಂದರಕಾಂಡ ಪಾರಾಯಣ ಮಾಡಿ',
  ),
  'Offer milk-based prasad and distribute to neighbors': (
    'दूध का प्रसाद चढ़ाएँ और पड़ोसियों में बाँटें',
    'ಹಾಲಿನ ಪ್ರಸಾದ ಅರ್ಪಿಸಿ ನೆರೆಹೊರೆಯವರಿಗೆ ಹಂಚಿ',
  ),
  'Reflect on the day with gratitude': (
    'दिन के लिए आभार मानें',
    'ದಿನದ ಬಗ್ಗೆ ಕೃತಜ್ಞತೆಯಿಂದ ಯೋಚಿಸಿ',
  ),
  'Use warm diya lighting and soft shankh/bell resonance': (
    'दीये की रोशनी और शंख-घंटी की धीमी ध्वनि रखें',
    'ದೀಪದ ಬೆಳಕು ಮತ್ತು ಶಂಖ-ಗಂಟೆಯ ಮೃದು ನಾದ ಇರಲಿ',
  ),
  'Keep the prasad simple, fresh, and sattvic': (
    'प्रसाद सादा, ताज़ा और सात्विक रखें',
    'ಪ್ರಸಾದ ಸರಳ, ತಾಜಾ ಮತ್ತು ಸಾತ್ವಿಕವಾಗಿರಲಿ',
  ),

  // 10 PM to 4 AM
  'NISHITA KAAL': ('निशीथ काल', 'ನಿಶೀಥ ಕಾಲ'),
  'Nishita & Shanti · Quiet Japa & Rest': (
    'निशीथ और शांति · मौन जप और विश्राम',
    'ನಿಶೀಥ ಮತ್ತು ಶಾಂತಿ · ಮೌನ ಜಪ ಮತ್ತು ವಿಶ್ರಾಂತಿ',
  ),
  'Deep, still night hours suited for silent mantra japa, inner stillness, and restorative rest before Brahma Muhurat.': (
    'रात का गहरा शांत समय। मौन मंत्र जप और ब्रह्म मुहूर्त से पहले विश्राम के लिए।',
    'ರಾತ್ರಿಯ ಆಳವಾದ ಶಾಂತ ಸಮಯ. ಮೌನ ಮಂತ್ರ ಜಪ ಮತ್ತು ಬ್ರಾಹ್ಮೀ ಮುಹೂರ್ತಕ್ಕೆ ಮೊದಲು ವಿಶ್ರಾಂತಿಗಾಗಿ.',
  ),
  'Promotes deep mental stillness and undisturbed sleep': (
    'मन शांत होता है और गहरी नींद आती है',
    'ಮನಸ್ಸು ಶಾಂತವಾಗಿ ಒಳ್ಳೆಯ ನಿದ್ರೆ ಬರುತ್ತದೆ',
  ),
  'Sacred for Shiva Nishita worship on Shivaratri & special nights': (
    'शिवरात्रि और विशेष रातों में निशीथ शिव पूजा के लिए पवित्र',
    'ಶಿವರಾತ್ರಿ ಮತ್ತು ವಿಶೇಷ ರಾತ್ರಿಗಳಲ್ಲಿ ಶಿವ ಪೂಜೆಗೆ ಪವಿತ್ರ',
  ),
  'Prepares mind and body for an early morning start': (
    'सुबह जल्दी उठने के लिए मन और शरीर तैयार होते हैं',
    'ಬೆಳಿಗ್ಗೆ ಬೇಗ ಏಳಲು ಮನಸ್ಸು ಮತ್ತು ದೇಹ ಸಿದ್ಧವಾಗುತ್ತದೆ',
  ),
  'Practice 5 minutes of silent breath awareness or Om chanting': (
    '5 मिनट शांति से साँस पर ध्यान दें या ॐ जपें',
    '5 ನಿಮಿಷ ಉಸಿರಿನ ಮೇಲೆ ಗಮನ ಅಥವಾ ಓಂ ಜಪ ಮಾಡಿ',
  ),
  'Keep the altar clean and covered respectfully for the night': (
    'रात के लिए पूजा स्थान साफ़ करके आदर से ढक दें',
    'ರಾತ್ರಿಗೆ ಪೂಜಾ ಸ್ಥಳ ಸ್ವಚ್ಛಗೊಳಿಸಿ ಗೌರವದಿಂದ ಮುಚ್ಚಿ',
  ),
  'Rest early to wake refreshed at dawn': (
    'जल्दी सोएँ ताकि सुबह ताज़ा उठें',
    'ಬೆಳಿಗ್ಗೆ ಉಲ್ಲಾಸದಿಂದ ಏಳಲು ಬೇಗ ಮಲಗಿ',
  ),
  'Avoid heavy meals or stimulating screens late at night': (
    'देर रात भारी खाना और फ़ोन न लें',
    'ತಡರಾತ್ರಿ ಭಾರಿ ಊಟ ಮತ್ತು ಫೋನ್ ಬೇಡ',
  ),
  'Set out tomorrow’s puja items peacefully before sleeping': (
    'सोने से पहले कल की पूजा का सामान निकाल लें',
    'ಮಲಗುವ ಮೊದಲು ನಾಳೆಯ ಪೂಜಾ ಸಾಮಗ್ರಿ ಸಿದ್ಧವಾಗಿಡಿ',
  ),
};
