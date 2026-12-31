/// Text used by both apps: shared screens, statuses and server messages. (Hindi, Kannada)
const commonTexts = <String, (String, String)>{
  // Buttons and general
  'Update Required': ('अपडेट ज़रूरी है', 'ಅಪ್‌ಡೇಟ್ ಅಗತ್ಯವಿದೆ'),
  'Retry': ('फिर कोशिश करें', 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ'),
  'Back': ('वापस', 'ಹಿಂದೆ'),
  'Submit': ('जमा करें', 'ಸಲ್ಲಿಸಿ'),
  'Send': ('भेजें', 'ಕಳುಹಿಸಿ'),
  'No': ('नहीं', 'ಇಲ್ಲ'),
  'Cancel': ('रद्द करें', 'ರದ್ದುಮಾಡಿ'),
  'Cancelled. Nothing was sent.': (
    'रद्द कर दिया। कुछ नहीं भेजा गया।',
    'ರದ್ದಾಗಿದೆ. ಏನನ್ನೂ ಕಳುಹಿಸಿಲ್ಲ.',
  ),
  'Close': ('बंद करें', 'ಮುಚ್ಚಿ'),
  'Please fill this in': ('कृपया यह भरें', 'ದಯವಿಟ್ಟು ಇದನ್ನು ತುಂಬಿರಿ'),

  // Written address
  'Flat / house no.': ('फ़्लैट / मकान नं.', 'ಫ್ಲ್ಯಾಟ್ / ಮನೆ ಸಂ.'),
  'Floor': ('मंज़िल', 'ಮಹಡಿ'),
  'Building / apartment name': (
    'बिल्डिंग / अपार्टमेंट का नाम',
    'ಕಟ್ಟಡ / ಅಪಾರ್ಟ್‌ಮೆಂಟ್ ಹೆಸರು',
  ),
  'Block / tower': ('ब्लॉक / टावर', 'ಬ್ಲಾಕ್ / ಟವರ್'),
  'Street and area': ('गली और इलाका', 'ಬೀದಿ ಮತ್ತು ಪ್ರದೇಶ'),
  'Landmark (optional)': ('पहचान की जगह (ज़रूरी नहीं)', 'ಹೆಗ್ಗುರುತು (ಐಚ್ಛಿಕ)'),
  'Add the flat or house number, or the building name': (
    'फ़्लैट या मकान नंबर, या बिल्डिंग का नाम लिखें',
    'ಫ್ಲ್ಯಾಟ್ ಅಥವಾ ಮನೆ ಸಂಖ್ಯೆ, ಇಲ್ಲವೇ ಕಟ್ಟಡದ ಹೆಸರು ಬರೆಯಿರಿ',
  ),
  'Add the street and area': (
    'गली और इलाका लिखें',
    'ಬೀದಿ ಮತ್ತು ಪ್ರದೇಶ ಬರೆಯಿರಿ',
  ),

  // Terms window (keep in step with /legal/terms on the server)
  'Terms and conditions': ('नियम और शर्तें', 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು'),
  'Scroll to the end to agree': (
    'सहमति देने के लिए अंत तक पढ़ें',
    'ಒಪ್ಪಿಗೆ ನೀಡಲು ಕೊನೆಯವರೆಗೆ ಓದಿ',
  ),
  'I have read these terms and I agree': (
    'मैंने ये शर्तें पढ़ ली हैं और मैं सहमत हूँ',
    'ನಾನು ಈ ನಿಯಮಗಳನ್ನು ಓದಿದ್ದೇನೆ ಮತ್ತು ಒಪ್ಪುತ್ತೇನೆ',
  ),
  'Agree and continue': ('सहमत हूँ, आगे बढ़ें', 'ಒಪ್ಪಿ ಮುಂದುವರಿಸಿ'),
  'My promises as a Vidhi Pandit': (
    'विधि पंडित के रूप में मेरे वादे',
    'ವಿಧಿ ಪಂಡಿತನಾಗಿ ನನ್ನ ಭರವಸೆಗಳು',
  ),
  'I will arrive on time.': (
    'मैं समय पर पहुँचूँगा।',
    'ನಾನು ಸಮಯಕ್ಕೆ ಸರಿಯಾಗಿ ಬರುತ್ತೇನೆ.',
  ),
  'I will charge only the price shown and ask for no extra money.': (
    'मैं केवल दिखाई गई कीमत लूँगा और अलग से पैसे नहीं माँगूँगा।',
    'ತೋರಿಸಿದ ಬೆಲೆ ಮಾತ್ರ ಪಡೆಯುತ್ತೇನೆ, ಹೆಚ್ಚುವರಿ ಹಣ ಕೇಳುವುದಿಲ್ಲ.',
  ),
  'I will behave respectfully in every home.': (
    'मैं हर घर में सम्मान से पेश आऊँगा।',
    'ಪ್ರತಿ ಮನೆಯಲ್ಲೂ ಗೌರವದಿಂದ ವರ್ತಿಸುತ್ತೇನೆ.',
  ),
  'I will not take customers outside Vidhi.': (
    'मैं ग्राहकों को विधि से बाहर नहीं ले जाऊँगा।',
    'ಗ್ರಾಹಕರನ್ನು ವಿಧಿಯ ಹೊರಗೆ ಕರೆದೊಯ್ಯುವುದಿಲ್ಲ.',
  ),
  'Bookings and payment': ('बुकिंग और भुगतान', 'ಬುಕಿಂಗ್ ಮತ್ತು ಪಾವತಿ'),
  'A Pandit must accept a request before the customer pays the advance.': (
    'पंडितजी के स्वीकार करने के बाद ही ग्राहक अग्रिम भुगतान करते हैं।',
    'ಪಂಡಿತರು ಒಪ್ಪಿದ ನಂತರವೇ ಗ್ರಾಹಕರು ಮುಂಗಡ ಪಾವತಿಸುತ್ತಾರೆ.',
  ),
  'The balance is due before the puja is closed.': (
    'बाकी राशि पूजा पूरी दर्ज होने से पहले देनी होती है।',
    'ಪೂಜೆ ಮುಕ್ತಾಯಗೊಳಿಸುವ ಮೊದಲು ಬಾಕಿ ಹಣ ಪಾವತಿಸಬೇಕು.',
  ),
  'Start and completion codes are shared only when the puja really starts and ends.': (
    'शुरू और समाप्ति के कोड तभी बताए जाते हैं जब पूजा सच में शुरू और पूरी हो।',
    'ಪೂಜೆ ನಿಜವಾಗಿ ಆರಂಭವಾದಾಗ ಮತ್ತು ಮುಗಿದಾಗ ಮಾತ್ರ ಆರಂಭ ಮತ್ತು ಮುಕ್ತಾಯದ ಕೋಡ್ ನೀಡಬೇಕು.',
  ),
  'Cancellation and refunds': (
    'रद्द करना और पैसे वापसी',
    'ರದ್ದತಿ ಮತ್ತು ಹಣ ವಾಪಸಾತಿ',
  ),
  'Full refund if no Pandit has accepted yet, or if we or the Pandit cancel and there is no replacement.': (
    'अगर किसी पंडितजी ने स्वीकार नहीं किया है, या हम या पंडितजी रद्द करें और दूसरे पंडितजी न मिलें, तो पूरे पैसे वापस।',
    'ಯಾವ ಪಂಡಿತರೂ ಒಪ್ಪದಿದ್ದರೆ, ಅಥವಾ ನಾವು ಇಲ್ಲವೇ ಪಂಡಿತರು ರದ್ದುಮಾಡಿ ಬದಲಿ ಸಿಗದಿದ್ದರೆ, ಪೂರ್ಣ ಹಣ ವಾಪಸು.',
  ),
  'Otherwise: more than 72 hours before the puja 100%, 24 to 72 hours 50%, under 24 hours no refund.': (
    'नहीं तो: पूजा से 72 घंटे से ज़्यादा पहले 100%, 24 से 72 घंटे पहले 50%, 24 घंटे से कम में कुछ वापस नहीं।',
    'ಇಲ್ಲದಿದ್ದರೆ: ಪೂಜೆಗೆ 72 ಗಂಟೆಗಿಂತ ಹೆಚ್ಚು ಮೊದಲು 100%, 24 ರಿಂದ 72 ಗಂಟೆ 50%, 24 ಗಂಟೆಗಿಂತ ಕಡಿಮೆ ಇದ್ದರೆ ವಾಪಸು ಇಲ್ಲ.',
  ),
  'Conduct': ('आचरण', 'ನಡವಳಿಕೆ'),
  'Be respectful and keep payments inside Vidhi. We may suspend accounts that misuse the service.': (
    'सम्मान से पेश आएँ और भुगतान विधि में ही करें। सेवा का गलत इस्तेमाल करने वाले खाते हम बंद कर सकते हैं।',
    'ಗೌರವದಿಂದ ವರ್ತಿಸಿ, ಪಾವತಿಯನ್ನು ವಿಧಿಯಲ್ಲೇ ಮಾಡಿ. ಸೇವೆ ದುರುಪಯೋಗ ಮಾಡುವ ಖಾತೆಗಳನ್ನು ನಾವು ಸ್ಥಗಿತಗೊಳಿಸಬಹುದು.',
  ),
  'Copy': ('कॉपी करें', 'ನಕಲಿಸಿ'),
  'Apply': ('लागू करें', 'ಅನ್ವಯಿಸಿ'),
  'Hide': ('छिपाएँ', 'ಮರೆಮಾಡಿ'),
  'View ({0})': ('देखें ({0})', 'ನೋಡಿ ({0})'),
  'New': ('नए', 'ಹೊಸ'),
  'Reason': ('कारण', 'ಕಾರಣ'),
  'Panditji': ('पंडितजी', 'ಪಂಡಿತರು'),
  'Namaste, ': ('नमस्ते, ', 'ನಮಸ್ತೆ, '),
  'Open {0} in your browser': (
    'अपने ब्राउज़र में {0} खोलें',
    'ನಿಮ್ಮ ಬ್ರೌಸರ್‌ನಲ್ಲಿ {0} ತೆರೆಯಿರಿ',
  ),
  'Dev OTP: {0}': ('टेस्ट ओटीपी: {0}', 'ಟೆಸ್ಟ್ OTP: {0}'),

  // Profile and account
  'Profile': ('प्रोफ़ाइल', 'ಪ್ರೊಫೈಲ್'),
  'My Profile': ('मेरी प्रोफ़ाइल', 'ನನ್ನ ಪ್ರೊಫೈಲ್'),
  'Full Name': ('पूरा नाम', 'ಪೂರ್ಣ ಹೆಸರು'),
  'Save Profile': ('प्रोफ़ाइल सेव करें', 'ಪ್ರೊಫೈಲ್ ಉಳಿಸಿ'),
  'Preferences & Settings': (
    'पसंद और सेटिंग्स',
    'ಆದ್ಯತೆಗಳು ಮತ್ತು ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
  ),
  'App Language': ('ऐप की भाषा', 'ಆ್ಯಪ್ ಭಾಷೆ'),
  'Privacy Policy': ('गोपनीयता नीति', 'ಗೌಪ್ಯತಾ ನೀತಿ'),
  'Sign Out': ('साइन आउट', 'ಸೈನ್ ಔಟ್'),
  'Delete My Account': ('मेरा खाता हटाएँ', 'ನನ್ನ ಖಾತೆ ಅಳಿಸಿ'),
  'Delete Account?': ('खाता हटाएँ?', 'ಖಾತೆ ಅಳಿಸಬೇಕೇ?'),
  'Delete Account': ('खाता हटाएँ', 'ಖಾತೆ ಅಳಿಸಿ'),
  'Type DELETE to confirm': (
    'पक्का करने के लिए DELETE लिखें',
    'ಖಚಿತಪಡಿಸಲು DELETE ಎಂದು ಬರೆಯಿರಿ',
  ),
  'Could not delete account: {0}': (
    'खाता नहीं हट सका: {0}',
    'ಖಾತೆ ಅಳಿಸಲು ಆಗಲಿಲ್ಲ: {0}',
  ),
  'Please check the details and try again.': (
    'कृपया जानकारी जाँचकर फिर कोशिश करें।',
    'ದಯವಿಟ್ಟು ವಿವರಗಳನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Enter the 6-digit OTP.': ('6 अंकों का ओटीपी डालें।', '6 ಅಂಕಿಯ OTP ನಮೂದಿಸಿ.'),
  'Send a new OTP': ('नया ओटीपी भेजें', 'ಹೊಸ OTP ಕಳುಹಿಸಿ'),
  'Please enter a valid mobile number.': (
    'कृपया सही मोबाइल नंबर डालें।',
    'ದಯವಿಟ್ಟು ಸರಿಯಾದ ಮೊಬೈಲ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ.',
  ),
  'ID-checked Panditjis · Transparent Pricing': (
    'पहचान जाँचे हुए पंडितजी · साफ़ कीमत',
    'ಗುರುತು ಪರಿಶೀಲಿಸಿದ ಪಂಡಿತರು · ಸ್ಪಷ್ಟ ಬೆಲೆ',
  ),
  'Verified: photo, ID and references checked': (
    'सत्यापित: फ़ोटो, पहचान पत्र और जानने वालों की जाँच हो चुकी है',
    'ದೃಢೀಕರಿಸಲಾಗಿದೆ: ಫೋಟೋ, ಗುರುತಿನ ಚೀಟಿ ಮತ್ತು ಪರಿಚಿತರನ್ನು ಪರಿಶೀಲಿಸಲಾಗಿದೆ',
  ),
  'ID-checked Panditji': (
    'पहचान जाँचे हुए पंडितजी',
    'ಗುರುತು ಪರಿಶೀಲಿಸಿದ ಪಂಡಿತರು',
  ),

  // Bookings
  'Booking Details': ('बुकिंग की जानकारी', 'ಬುಕಿಂಗ್ ವಿವರಗಳು'),
  'Failed to load booking': ('बुकिंग नहीं खुल सकी', 'ಬುಕಿಂಗ್ ತೆರೆಯಲು ಆಗಲಿಲ್ಲ'),
  'Ref: {0}': ('संदर्भ: {0}', 'ಉಲ್ಲೇಖ: {0}'),
  'Sankalp / Notes': ('संकल्प / टिप्पणी', 'ಸಂಕಲ್ಪ / ಟಿಪ್ಪಣಿ'),
  'Cancel this booking?': ('यह बुकिंग रद्द करें?', 'ಈ ಬುಕಿಂಗ್ ರದ್ದುಮಾಡಬೇಕೇ?'),
  'Cancel booking': ('बुकिंग रद्द करें', 'ಬುಕಿಂಗ್ ರದ್ದುಮಾಡಿ'),
  'Booking cancelled': ('बुकिंग रद्द हो गई', 'ಬುಕಿಂಗ್ ರದ್ದಾಗಿದೆ'),
  "You've reached the end of your bookings": (
    'आपकी सभी बुकिंग यहाँ तक हैं',
    'ನಿಮ್ಮ ಎಲ್ಲಾ ಬುಕಿಂಗ್‌ಗಳು ಇಷ್ಟೇ',
  ),
  'Sacred Puja': ('पूजा', 'ಪೂಜೆ'),
  'Puja in Progress': ('पूजा चल रही है', 'ಪೂಜೆ ನಡೆಯುತ್ತಿದೆ'),
  'Completed & Settled': (
    'पूरी हुई · भुगतान पूरा',
    'ಪೂರ್ಣಗೊಂಡಿದೆ · ಪಾವತಿ ಮುಗಿದಿದೆ',
  ),
  'Cancelled': ('रद्द', 'ರದ್ದಾಗಿದೆ'),
  'Payout Done': ('पंडितजी को भुगतान हो गया', 'ಪಂಡಿತರಿಗೆ ಪಾವತಿಯಾಗಿದೆ'),
  'Disputed': ('शिकायत की जाँच जारी', 'ದೂರು ಪರಿಶೀಲನೆಯಲ್ಲಿದೆ'),
  'Problem reported · Our team is checking': (
    'समस्या बताई गई · हमारी टीम जाँच कर रही है',
    'ಸಮಸ್ಯೆ ವರದಿಯಾಗಿದೆ · ನಮ್ಮ ತಂಡ ಪರಿಶೀಲಿಸುತ್ತಿದೆ',
  ),
  'Refunded': ('पैसे वापस किए गए', 'ಹಣ ಹಿಂತಿರುಗಿಸಲಾಗಿದೆ'),
  'Not Accepted': ('स्वीकार नहीं हुई', 'ಒಪ್ಪಿಕೊಂಡಿಲ್ಲ'),
  'Advance Paid': ('अग्रिम भुगतान हो गया', 'ಮುಂಗಡ ಪಾವತಿಯಾಗಿದೆ'),

  // Reporting a problem
  'Report a problem': ('समस्या बताएँ', 'ಸಮಸ್ಯೆ ತಿಳಿಸಿ'),
  'Customer not available': ('ग्राहक उपलब्ध नहीं थे', 'ಗ್ರಾಹಕರು ಲಭ್ಯವಿರಲಿಲ್ಲ'),
  'Pandit did not arrive': ('पंडितजी नहीं आए', 'ಪಂಡಿತರು ಬರಲಿಲ್ಲ'),
  'Puja not completed fully': ('पूजा पूरी नहीं हुई', 'ಪೂಜೆ ಪೂರ್ಣವಾಗಲಿಲ್ಲ'),
  'Payment problem': ('भुगतान की समस्या', 'ಪಾವತಿ ಸಮಸ್ಯೆ'),
  'Behaviour problem': ('व्यवहार की समस्या', 'ವರ್ತನೆಯ ಸಮಸ್ಯೆ'),
  'What happened?': ('क्या हुआ?', 'ಏನಾಯಿತು?'),
  'Our team will contact you. In an emergency call 112.': (
    'हमारी टीम आपसे संपर्क करेगी। आपातकाल में 112 पर कॉल करें।',
    'ನಮ್ಮ ತಂಡ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತದೆ. ತುರ್ತು ಸಂದರ್ಭದಲ್ಲಿ 112 ಗೆ ಕರೆ ಮಾಡಿ.',
  ),
  'Report sent. Our team will follow up.': (
    'शिकायत भेज दी गई। हमारी टीम आपसे बात करेगी।',
    'ದೂರು ಕಳುಹಿಸಲಾಗಿದೆ. ನಮ್ಮ ತಂಡ ಸಂಪರ್ಕಿಸುತ್ತದೆ.',
  ),

  // Months and days
  'Jan': ('जन', 'ಜನ'),
  'Feb': ('फ़र', 'ಫೆಬ್ರ'),
  'Mar': ('मार्च', 'ಮಾರ್ಚ್'),
  'Apr': ('अप्रैल', 'ಏಪ್ರಿ'),
  'May': ('मई', 'ಮೇ'),
  'Jun': ('जून', 'ಜೂನ್'),
  'Jul': ('जुल', 'ಜುಲೈ'),
  'Aug': ('अग', 'ಆಗ'),
  'Sep': ('सित', 'ಸೆಪ್ಟೆಂ'),
  'Oct': ('अक्टू', 'ಅಕ್ಟೋ'),
  'Nov': ('नव', 'ನವೆಂ'),
  'Dec': ('दिस', 'ಡಿಸೆಂ'),
  'Mon': ('सोम', 'ಸೋಮ'),
  'Tue': ('मंगल', 'ಮಂಗಳ'),
  'Wed': ('बुध', 'ಬುಧ'),
  'Thu': ('गुरु', 'ಗುರು'),
  'Fri': ('शुक्र', 'ಶುಕ್ರ'),
  'Sat': ('शनि', 'ಶನಿ'),
  'Sun': ('रवि', 'ಭಾನು'),
  'Morning': ('सुबह', 'ಬೆಳಿಗ್ಗೆ'),
  'Midday': ('दोपहर', 'ಮಧ್ಯಾಹ್ನ'),
  'Evening': ('शाम', 'ಸಂಜೆ'),
  'Night': ('रात', 'ರಾತ್ರಿ'),

  // Connection problems
  'Could not reach Vidhi. Check your internet and try again.': (
    'विधि से संपर्क नहीं हो सका। अपना इंटरनेट देखें और फिर कोशिश करें।',
    'ವಿಧಿಯನ್ನು ಸಂಪರ್ಕಿಸಲು ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Vidhi server is taking too long. Please try again.': (
    'सर्वर से जवाब आने में देर हो रही है। फिर कोशिश करें।',
    'ಸರ್ವರ್ ಉತ್ತರಿಸಲು ತಡವಾಗುತ್ತಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Unable to reach Vidhi server. Please try again.': (
    'सर्वर से संपर्क नहीं हो सका। फिर कोशिश करें।',
    'ಸರ್ವರ್ ಸಂಪರ್ಕ ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Vidhi server is busy. Please try again.': (
    'सर्वर अभी व्यस्त है। फिर कोशिश करें।',
    'ಸರ್ವರ್ ಕಾರ್ಯನಿರತವಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Request failed ({0})': ('काम नहीं हो सका ({0})', 'ವಿನಂತಿ ವಿಫಲವಾಗಿದೆ ({0})'),
  'Could not load the file ({0})': (
    'फ़ाइल नहीं खुल सकी ({0})',
    'ಫೈಲ್ ತೆರೆಯಲು ಆಗಲಿಲ್ಲ ({0})',
  ),

  // Referrals
  'Refer & Earn': ('दोस्तों को जोड़ें और कमाएँ', 'ಪರಿಚಯಿಸಿ ಮತ್ತು ಗಳಿಸಿ'),
  'Share your code with friends & family to earn ₹200 credit per completed referral.': (
    'अपना कोड दोस्तों और परिवार को दें। हर पूरे रेफ़रल पर ₹200 क्रेडिट पाएँ।',
    'ನಿಮ್ಮ ಕೋಡ್ ಅನ್ನು ಸ್ನೇಹಿತರು ಮತ್ತು ಕುಟುಂಬದವರಿಗೆ ನೀಡಿ. ಪೂರ್ಣಗೊಂಡ ಪ್ರತಿ ರೆಫರಲ್‌ಗೆ ₹200 ಕ್ರೆಡಿಟ್ ಪಡೆಯಿರಿ.',
  ),
  'Use my Vidhi referral code {0} when booking your next puja!': (
    'अगली पूजा बुक करते समय मेरा विधि रेफ़रल कोड {0} डालें!',
    'ಮುಂದಿನ ಪೂಜೆ ಬುಕ್ ಮಾಡುವಾಗ ನನ್ನ ವಿಧಿ ರೆಫರಲ್ ಕೋಡ್ {0} ಬಳಸಿ!',
  ),
  'Referral code {0} copied!': (
    'रेफ़रल कोड {0} कॉपी हो गया!',
    'ರೆಫರಲ್ ಕೋಡ್ {0} ನಕಲಾಗಿದೆ!',
  ),
  'Please enter a valid referral code.': (
    'कृपया सही रेफ़रल कोड डालें।',
    'ದಯವಿಟ್ಟು ಸರಿಯಾದ ರೆಫರಲ್ ಕೋಡ್ ನಮೂದಿಸಿ.',
  ),
  'Referral code applied successfully!': (
    'रेफ़रल कोड लागू हो गया!',
    'ರೆಫರಲ್ ಕೋಡ್ ಅನ್ವಯವಾಗಿದೆ!',
  ),
  'Could not load referrals': (
    'रेफ़रल नहीं खुल सके',
    'ರೆಫರಲ್‌ಗಳನ್ನು ತೆರೆಯಲು ಆಗಲಿಲ್ಲ',
  ),
  'Your Referral Code': ('आपका रेफ़रल कोड', 'ನಿಮ್ಮ ರೆಫರಲ್ ಕೋಡ್'),
  'Invited': ('बुलाए गए', 'ಆಹ್ವಾನಿತರು'),
  'Rewarded': ('इनाम मिला', 'ಬಹುಮಾನ ಸಿಕ್ಕಿದೆ'),
  'Earned': ('कमाई', 'ಗಳಿಕೆ'),
  'Have a Referral Code?': (
    'क्या आपके पास रेफ़रल कोड है?',
    'ರೆಫರಲ್ ಕೋಡ್ ಇದೆಯೇ?',
  ),
  'Friend’s Code': ('दोस्त का कोड', 'ಸ್ನೇಹಿತರ ಕೋಡ್'),
  'VDH-ABC123': ('VDH-ABC123', 'VDH-ABC123'),
  'Your Referrals': ('आपके रेफ़रल', 'ನಿಮ್ಮ ರೆಫರಲ್‌ಗಳು'),
  'No referrals yet. Share your code above to get started!': (
    'अभी कोई रेफ़रल नहीं है। ऊपर दिया कोड भेजकर शुरू करें!',
    'ಇನ್ನೂ ರೆಫರಲ್‌ಗಳಿಲ್ಲ. ಮೇಲಿನ ಕೋಡ್ ಹಂಚಿಕೊಂಡು ಪ್ರಾರಂಭಿಸಿ!',
  ),
  'Referral Reward: ₹{0}': ('रेफ़रल इनाम: ₹{0}', 'ರೆಫರಲ್ ಬಹುಮಾನ: ₹{0}'),
  "You've reached the end of your referrals": (
    'आपके सभी रेफ़रल यहाँ तक हैं',
    'ನಿಮ್ಮ ಎಲ್ಲಾ ರೆಫರಲ್‌ಗಳು ಇಷ್ಟೇ',
  ),
  'PENDING': ('बाकी है', 'ಬಾಕಿ ಇದೆ'),
  'REWARDED': ('इनाम मिला', 'ಬಹುಮಾನ ಸಿಕ್ಕಿದೆ'),

  // Map
  'Select Location': ('जगह चुनें', 'ಸ್ಥಳ ಆಯ್ಕೆಮಾಡಿ'),
  'Confirm Location': ('यही जगह है', 'ಸ್ಥಳ ಖಚಿತಪಡಿಸಿ'),
  'Pin ({0}, {1})': ('पिन ({0}, {1})', 'ಪಿನ್ ({0}, {1})'),
  'PIN: {0}': ('पिन कोड: {0}', 'ಪಿನ್ ಕೋಡ್: {0}'),
  'Please turn on Location / GPS on your phone.': (
    'कृपया अपने फ़ोन में लोकेशन / GPS चालू करें।',
    'ದಯವಿಟ್ಟು ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಲೊಕೇಶನ್ / GPS ಆನ್ ಮಾಡಿ.',
  ),
  'Location permission denied.': (
    'लोकेशन की अनुमति नहीं मिली।',
    'ಲೊಕೇಶನ್ ಅನುಮತಿ ಸಿಕ್ಕಿಲ್ಲ.',
  ),
  'Could not get current location. Try searching or dragging the map.': (
    'आपकी जगह नहीं मिली। खोजें या नक्शे को खिसकाएँ।',
    'ನಿಮ್ಮ ಸ್ಥಳ ಸಿಗಲಿಲ್ಲ. ಹುಡುಕಿ ಅಥವಾ ನಕ್ಷೆಯನ್ನು ಸರಿಸಿ.',
  ),
  'Location not found. Try area or PIN code.': (
    'जगह नहीं मिली। इलाके का नाम या पिन कोड डालें।',
    'ಸ್ಥಳ ಸಿಗಲಿಲ್ಲ. ಪ್ರದೇಶದ ಹೆಸರು ಅಥವಾ ಪಿನ್ ಕೋಡ್ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Search area, landmark, or PIN': (
    'इलाका, पहचान की जगह या पिन खोजें',
    'ಪ್ರದೇಶ, ಹೆಗ್ಗುರುತು ಅಥವಾ ಪಿನ್ ಹುಡುಕಿ',
  ),
  'Current Location': ('अभी की जगह', 'ಈಗಿನ ಸ್ಥಳ'),
  'Updating address...': (
    'पता देखा जा रहा है...',
    'ವಿಳಾಸ ನವೀಕರಿಸಲಾಗುತ್ತಿದೆ...',
  ),
  'Bengaluru, Karnataka': ('बेंगलुरु, कर्नाटक', 'ಬೆಂಗಳೂರು, ಕರ್ನಾಟಕ'),
  'Bengaluru': ('बेंगलुरु', 'ಬೆಂಗಳೂರು'),
  'Indiranagar': ('इंदिरानगर', 'ಇಂದಿರಾನಗರ'),
  'Koramangala': ('कोरमंगला', 'ಕೋರಮಂಗಲ'),
  'Jayanagar': ('जयनगर', 'ಜಯನಗರ'),
  'Whitefield': ('व्हाइटफ़ील्ड', 'ವೈಟ್‌ಫೀಲ್ಡ್'),
  'Malleshwaram': ('मल्लेश्वरम', 'ಮಲ್ಲೇಶ್ವರಂ'),

  // Puja cards, samagri and sankalp
  '{0} mins': ('{0} मिनट', '{0} ನಿಮಿಷ'),
  'Samagri Included': ('सामग्री शामिल', 'ಸಾಮಗ್ರಿ ಸೇರಿದೆ'),
  'Samagri Checklist Ready': ('सामग्री की सूची तैयार', 'ಸಾಮಗ್ರಿ ಪಟ್ಟಿ ಸಿದ್ಧ'),
  'Select Date & Muhurat Slot': (
    'तारीख और मुहूर्त चुनें',
    'ದಿನಾಂಕ ಮತ್ತು ಮುಹೂರ್ತ ಆಯ್ಕೆಮಾಡಿ',
  ),
  'Kalash, Coconut & Mango Leaves': (
    'कलश, नारियल और आम के पत्ते',
    'ಕಲಶ, ತೆಂಗಿನಕಾಯಿ ಮತ್ತು ಮಾವಿನ ಎಲೆ',
  ),
  'Panchamrit (Milk, Curd, Ghee, Honey, Sugar)': (
    'पंचामृत (दूध, दही, घी, शहद, शक्कर)',
    'ಪಂಚಾಮೃತ (ಹಾಲು, ಮೊಸರು, ತುಪ್ಪ, ಜೇನು, ಸಕ್ಕರೆ)',
  ),
  'Tulsi Leaves, Betel Leaves & Supari': (
    'तुलसी पत्ते, पान के पत्ते और सुपारी',
    'ತುಳಸಿ, ವೀಳ್ಯದೆಲೆ ಮತ್ತು ಅಡಿಕೆ',
  ),
  'Haldi, Kumkum, Chandan, Akshata & Camphor': (
    'हल्दी, कुमकुम, चंदन, अक्षत और कपूर',
    'ಅರಿಶಿನ, ಕುಂಕುಮ, ಚಂದನ, ಅಕ್ಷತೆ ಮತ್ತು ಕರ್ಪೂರ',
  ),
  'Banana Leaves, Flowers & Fruits': (
    'केले के पत्ते, फूल और फल',
    'ಬಾಳೆ ಎಲೆ, ಹೂವು ಮತ್ತು ಹಣ್ಣು',
  ),
  'Suji Halwa / Sheera Prasad': (
    'सूजी का हलवा / शीरा प्रसाद',
    'ರವೆ ಸಜ್ಜಿಗೆ / ಶಿರಾ ಪ್ರಸಾದ',
  ),
  'Hawan Kund & Mango Wood Samidha': (
    'हवन कुंड और आम की समिधा',
    'ಹೋಮ ಕುಂಡ ಮತ್ತು ಮಾವಿನ ಸಮಿತ್ತು',
  ),
  'Pure Cow Ghee & Hawan Samagri Mix': (
    'गाय का शुद्ध घी और हवन सामग्री',
    'ಶುದ್ಧ ಹಸುವಿನ ತುಪ್ಪ ಮತ್ತು ಹೋಮ ಸಾಮಗ್ರಿ',
  ),
  'Camphor, Loban & Dhoop': ('कपूर, लोबान और धूप', 'ಕರ್ಪೂರ, ಲೋಬಾನ ಮತ್ತು ಧೂಪ'),
  'Kalash, Coconut & Red Cloth': (
    'कलश, नारियल और लाल कपड़ा',
    'ಕಲಶ, ತೆಂಗಿನಕಾಯಿ ಮತ್ತು ಕೆಂಪು ಬಟ್ಟೆ',
  ),
  'Haldi, Kumkum, Incense & Camphor': (
    'हल्दी, कुमकुम, अगरबत्ती और कपूर',
    'ಅರಿಶಿನ, ಕುಂಕುಮ, ಊದುಬತ್ತಿ ಮತ್ತು ಕರ್ಪೂರ',
  ),
  'Fresh Flowers, Fruits & Sweets': (
    'ताज़े फूल, फल और मिठाई',
    'ತಾಜಾ ಹೂವು, ಹಣ್ಣು ಮತ್ತು ಸಿಹಿ',
  ),
  'Diya with Cotton Wicks & Ghee': (
    'दीया, रुई की बत्ती और घी',
    'ದೀಪ, ಹತ್ತಿ ಬತ್ತಿ ಮತ್ತು ತುಪ್ಪ',
  ),
  'Samagri Checklist': ('सामग्री की सूची', 'ಸಾಮಗ್ರಿ ಪಟ್ಟಿ'),
  'Panditji brings core puja samagri; keep fruits & prasad ready.': (
    'मुख्य पूजा सामग्री पंडितजी लाएँगे; फल और प्रसाद तैयार रखें।',
    'ಮುಖ್ಯ ಪೂಜಾ ಸಾಮಗ್ರಿಯನ್ನು ಪಂಡಿತರು ತರುತ್ತಾರೆ; ಹಣ್ಣು ಮತ್ತು ಪ್ರಸಾದ ಸಿದ್ಧವಾಗಿಡಿ.',
  ),
  'Please arrange these items before Panditji arrives.': (
    'पंडितजी के आने से पहले ये चीज़ें तैयार रखें।',
    'ಪಂಡಿತರು ಬರುವ ಮೊದಲು ಈ ವಸ್ತುಗಳನ್ನು ಸಿದ್ಧಪಡಿಸಿ.',
  ),
  'Sankalp Details (Optional)': (
    'संकल्प की जानकारी (ज़रूरी नहीं)',
    'ಸಂಕಲ್ಪ ವಿವರಗಳು (ಐಚ್ಛಿಕ)',
  ),
  'Shared with your Panditji before the ritual begins': (
    'पूजा शुरू होने से पहले पंडितजी को बताई जाती है',
    'ಪೂಜೆ ಪ್ರಾರಂಭವಾಗುವ ಮೊದಲು ಪಂಡಿತರಿಗೆ ತಿಳಿಸಲಾಗುತ್ತದೆ',
  ),
  'Gotra': ('गोत्र', 'ಗೋತ್ರ'),
  'Sankalp': ('संकल्प', 'ಸಂಕಲ್ಪ'),
  'Note': ('टिप्पणी', 'ಟಿಪ್ಪಣಿ'),
  'Gotra (e.g. Kashyap, Bharadwaj)': (
    'गोत्र (जैसे कश्यप, भारद्वाज)',
    'ಗೋತ್ರ (ಉದಾ. ಕಶ್ಯಪ, ಭಾರದ್ವಾಜ)',
  ),
  'Devotee / Family Names for Sankalp': (
    'संकल्प के लिए परिवार के नाम',
    'ಸಂಕಲ್ಪಕ್ಕಾಗಿ ಕುಟುಂಬದವರ ಹೆಸರುಗಳು',
  ),
  'Special Request or Landmark Note': (
    'कोई खास बात या पहचान की जगह',
    'ವಿಶೇಷ ವಿನಂತಿ ಅಥವಾ ಹೆಗ್ಗುರುತು',
  ),
  '{0}, rated {1} out of 5': (
    '{0}, 5 में से {1} रेटिंग',
    '{0}, 5 ರಲ್ಲಿ {1} ರೇಟಿಂಗ್',
  ),
  '{0}, no ratings yet': (
    '{0}, अभी कोई रेटिंग नहीं',
    '{0}, ಇನ್ನೂ ರೇಟಿಂಗ್ ಇಲ್ಲ',
  ),

  // Languages a Pandit speaks
  'Speaks {0}': ('भाषाएँ: {0}', 'ಭಾಷೆಗಳು: {0}'),
  'Kannada': ('कन्नड़', 'ಕನ್ನಡ'),
  'Hindi': ('हिन्दी', 'ಹಿಂದಿ'),
  'English': ('अंग्रेज़ी', 'ಇಂಗ್ಲಿಷ್'),
  'Tamil': ('तमिल', 'ತಮಿಳು'),
  'Telugu': ('तेलुगु', 'ತೆಲುಗು'),
  'Marathi': ('मराठी', 'ಮರಾಠಿ'),
  'Sanskrit': ('संस्कृत', 'ಸಂಸ್ಕೃತ'),

  // Messages from the server
  'Too many tries for this number. Please try again after a few hours.': (
    'इस नंबर से बहुत बार कोशिश हुई। कृपया कुछ घंटे बाद फिर कोशिश करें।',
    'ಈ ಸಂಖ್ಯೆಯಿಂದ ಹಲವು ಬಾರಿ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ. ದಯವಿಟ್ಟು ಕೆಲವು ಗಂಟೆಗಳ ನಂತರ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Please wait before requesting another OTP': (
    'नया ओटीपी माँगने से पहले थोड़ा रुकें',
    'ಮತ್ತೊಂದು OTP ಕೇಳುವ ಮೊದಲು ಸ್ವಲ್ಪ ಕಾಯಿರಿ',
  ),
  'Too many invalid OTP attempts. Please request a new OTP.': (
    'कई बार गलत ओटीपी डाला गया। नया ओटीपी मँगाएँ।',
    'ಹಲವು ಬಾರಿ ತಪ್ಪು OTP ನಮೂದಿಸಲಾಗಿದೆ. ಹೊಸ OTP ಪಡೆಯಿರಿ.',
  ),
  'Could not send the OTP. Please try again shortly.': (
    'ओटीपी नहीं भेजा जा सका। थोड़ी देर में फिर कोशिश करें।',
    'OTP ಕಳುಹಿಸಲು ಆಗಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Invalid or expired OTP': (
    'ओटीपी गलत है या उसका समय खत्म हो गया',
    'OTP ತಪ್ಪಾಗಿದೆ ಅಥವಾ ಅವಧಿ ಮುಗಿದಿದೆ',
  ),
  'Cannot delete account while active or disputed bookings exist. Complete or resolve them first.': (
    'चालू बुकिंग या शिकायत रहते खाता नहीं हट सकता। पहले उन्हें पूरा करें।',
    'ಸಕ್ರಿಯ ಬುಕಿಂಗ್ ಅಥವಾ ದೂರು ಇರುವಾಗ ಖಾತೆ ಅಳಿಸಲಾಗದು. ಮೊದಲು ಅವುಗಳನ್ನು ಮುಗಿಸಿ.',
  ),
  'We still owe you earnings. Delete your account after they are paid.': (
    'आपकी कमाई का भुगतान अभी बाकी है। पैसे मिलने के बाद खाता हटाएँ।',
    'ನಿಮ್ಮ ಗಳಿಕೆಯ ಪಾವತಿ ಇನ್ನೂ ಬಾಕಿ ಇದೆ. ಹಣ ಬಂದ ನಂತರ ಖಾತೆಯನ್ನು ಅಳಿಸಿ.',
  ),
  'Your name was checked with your ID. Contact support to change it.': (
    'आपका नाम आपके पहचान पत्र से जाँचा गया है। बदलने के लिए सहायता टीम से संपर्क करें।',
    'ನಿಮ್ಮ ಹೆಸರನ್ನು ಗುರುತಿನ ಚೀಟಿಯೊಂದಿಗೆ ಪರಿಶೀಲಿಸಲಾಗಿದೆ. ಬದಲಿಸಲು ಸಹಾಯ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ.',
  ),
  'You have already reported this booking. Our team will contact you.': (
    'आप इस बुकिंग की शिकायत पहले ही कर चुके हैं। हमारी टीम आपसे संपर्क करेगी।',
    'ಈ ಬುಕಿಂಗ್ ಬಗ್ಗೆ ನೀವು ಈಗಾಗಲೇ ದೂರು ನೀಡಿದ್ದೀರಿ. ನಮ್ಮ ತಂಡ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತದೆ.',
  ),
  'No Pandit has accepted this booking yet. You can cancel it instead.': (
    'इस बुकिंग को अभी किसी पंडित जी ने स्वीकार नहीं किया है। आप इसे रद्द कर सकते हैं।',
    'ಈ ಬುಕಿಂಗ್ ಅನ್ನು ಇನ್ನೂ ಯಾವ ಪಂಡಿತರೂ ಸ್ವೀಕರಿಸಿಲ್ಲ. ನೀವು ಇದನ್ನು ರದ್ದು ಮಾಡಬಹುದು.',
  ),
  'Cannot delete account while pending or held payouts remain unsettled.': (
    'भुगतान बाकी रहते खाता नहीं हट सकता।',
    'ಪಾವತಿ ಬಾಕಿ ಇರುವಾಗ ಖಾತೆ ಅಳಿಸಲಾಗದು.',
  ),
  'New bookings are temporarily paused across the platform. Please try again later.':
      (
        'नई बुकिंग अभी कुछ समय के लिए बंद है। बाद में कोशिश करें।',
        'ಹೊಸ ಬುಕಿಂಗ್ ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಲ್ಲಿಸಲಾಗಿದೆ. ನಂತರ ಪ್ರಯತ್ನಿಸಿ.',
      ),
  'Bookings are not yet open for this city.': (
    'इस शहर में बुकिंग अभी शुरू नहीं हुई है।',
    'ಈ ನಗರದಲ್ಲಿ ಬುಕಿಂಗ್ ಇನ್ನೂ ಪ್ರಾರಂಭವಾಗಿಲ್ಲ.',
  ),
  'The puja time has passed. If the Pandit did not arrive, report a problem instead of cancelling.': (
    'पूजा का समय निकल गया है। पंडितजी नहीं आए तो रद्द करने की जगह समस्या बताएँ।',
    'ಪೂಜೆಯ ಸಮಯ ಮುಗಿದಿದೆ. ಪಂಡಿತರು ಬರದಿದ್ದರೆ ರದ್ದುಮಾಡುವ ಬದಲು ಸಮಸ್ಯೆ ತಿಳಿಸಿ.',
  ),
  'This address is linked to existing bookings and cannot be deleted.': (
    'यह पता किसी बुकिंग में है, इसलिए हट नहीं सकता।',
    'ಈ ವಿಳಾಸ ಬುಕಿಂಗ್‌ನಲ್ಲಿ ಇರುವುದರಿಂದ ಅಳಿಸಲಾಗದು.',
  ),
  'Too many wrong OTP attempts. Please try again in an hour or contact support.': (
    'कई बार गलत ओटीपी डाला गया। एक घंटे बाद कोशिश करें या सहायता से बात करें।',
    'ಹಲವು ಬಾರಿ ತಪ್ಪು OTP. ಒಂದು ಗಂಟೆ ನಂತರ ಪ್ರಯತ್ನಿಸಿ ಅಥವಾ ಸಹಾಯ ಕೇಂದ್ರ ಸಂಪರ್ಕಿಸಿ.',
  ),
  'Balance was already recorded or booking status changed': (
    'बाकी रकम पहले ही दर्ज है या बुकिंग बदल गई है',
    'ಬಾಕಿ ಈಗಾಗಲೇ ದಾಖಲಾಗಿದೆ ಅಥವಾ ಬುಕಿಂಗ್ ಬದಲಾಗಿದೆ',
  ),
  'Booking is no longer available or was reassigned': (
    'यह बुकिंग अब उपलब्ध नहीं है',
    'ಈ ಬುಕಿಂಗ್ ಈಗ ಲಭ್ಯವಿಲ್ಲ',
  ),
  'Booking is not currently offered to this Pandit': (
    'यह बुकिंग अभी आपके पास नहीं है',
    'ಈ ಬುಕಿಂಗ್ ಈಗ ನಿಮಗೆ ನೀಡಿಲ್ಲ',
  ),
  'The puja can start only after the booking is confirmed.': (
    'बुकिंग पक्की होने के बाद ही पूजा शुरू होगी',
    'ಬುಕಿಂಗ್ ಖಚಿತವಾದ ನಂತರವೇ ಪೂಜೆ ಪ್ರಾರಂಭಿಸಬಹುದು',
  ),
  'The puja can be completed only after it has started.': (
    'पूजा शुरू होने के बाद ही पूरी की जा सकती है',
    'ಪೂಜೆ ಪ್ರಾರಂಭವಾದ ನಂತರವೇ ಪೂರ್ಣಗೊಳಿಸಬಹುದು',
  ),
  'Cash can be recorded only after the puja has started.': (
    'नकद दर्ज करने से पहले पूजा शुरू होनी चाहिए',
    'ನಗದು ದಾಖಲಿಸುವ ಮೊದಲು ಪೂಜೆ ಪ್ರಾರಂಭವಾಗಿರಬೇಕು',
  ),
  'Booking not assigned to this Pandit': (
    'यह बुकिंग आपकी नहीं है',
    'ಈ ಬುಕಿಂಗ್ ನಿಮ್ಮದಲ್ಲ',
  ),
  'Booking not found': ('बुकिंग नहीं मिली', 'ಬುಕಿಂಗ್ ಸಿಗಲಿಲ್ಲ'),
  'Booking status changed; please refresh before cancelling': (
    'बुकिंग अभी बदली है। रद्द करने से पहले पेज ताज़ा करें।',
    'ಬುಕಿಂಗ್ ಈಗಷ್ಟೇ ಬದಲಾಗಿದೆ. ರದ್ದುಮಾಡುವ ಮೊದಲು ರಿಫ್ರೆಶ್ ಮಾಡಿ.',
  ),
  'Booking status changed; please refresh': (
    'बुकिंग अभी बदली है। पेज ताज़ा करें।',
    'ಬುಕಿಂಗ್ ಈಗಷ್ಟೇ ಬದಲಾಗಿದೆ. ರಿಫ್ರೆಶ್ ಮಾಡಿ.',
  ),
  'Booking was already completed or status changed': (
    'पूजा पहले ही पूरी हो चुकी है या बुकिंग बदल गई है',
    'ಪೂಜೆ ಈಗಾಗಲೇ ಪೂರ್ಣಗೊಂಡಿದೆ ಅಥವಾ ಬುಕಿಂಗ್ ಬದಲಾಗಿದೆ',
  ),
  'Customer must pay the pending balance before Completion OTP can be verified':
      (
        'समाप्ति ओटीपी से पहले ग्राहक को बाकी रकम देनी होगी',
        'ಮುಕ್ತಾಯ OTP ಗೆ ಮೊದಲು ಗ್ರಾಹಕರು ಬಾಕಿ ಪಾವತಿಸಬೇಕು',
      ),
  'Invalid Completion OTP': ('समाप्ति ओटीपी गलत है', 'ಮುಕ್ತಾಯ OTP ತಪ್ಪಾಗಿದೆ'),
  'This puja can be started from {0} hours before its time': (
    'यह पूजा अपने समय से {0} घंटे पहले से शुरू की जा सकती है',
    'ಈ ಪೂಜೆಯನ್ನು ನಿಗದಿತ ಸಮಯಕ್ಕಿಂತ {0} ಗಂಟೆ ಮೊದಲಿನಿಂದ ಪ್ರಾರಂಭಿಸಬಹುದು',
  ),
  'Invalid Start OTP': ('शुरुआत का ओटीपी गलत है', 'ಪ್ರಾರಂಭ OTP ತಪ್ಪಾಗಿದೆ'),
  'Only accepted or confirmed bookings can be cancelled by Pandit': (
    'केवल स्वीकार की हुई बुकिंग ही रद्द हो सकती है',
    'ಒಪ್ಪಿಕೊಂಡ ಬುಕಿಂಗ್ ಮಾತ್ರ ರದ್ದುಮಾಡಬಹುದು',
  ),
  'Pandit is not available at the requested new time': (
    'नए समय पर पंडितजी उपलब्ध नहीं हैं',
    'ಹೊಸ ಸಮಯದಲ್ಲಿ ಪಂಡಿತರು ಲಭ್ಯವಿಲ್ಲ',
  ),
  'Pandit no longer available for this time slot': (
    'इस समय पंडितजी अब उपलब्ध नहीं हैं',
    'ಈ ಸಮಯಕ್ಕೆ ಪಂಡಿತರು ಈಗ ಲಭ್ಯವಿಲ್ಲ',
  ),
  'Please provide a brief reason for declining this booking': (
    'बुकिंग अस्वीकार करने का कारण लिखें',
    'ಬುಕಿಂಗ್ ನಿರಾಕರಿಸಲು ಕಾರಣ ಬರೆಯಿರಿ',
  ),
  'Puja not serviceable in this city': (
    'यह पूजा इस शहर में उपलब्ध नहीं है',
    'ಈ ಪೂಜೆ ಈ ನಗರದಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲ',
  ),
  'Selected Pandit has an overlapping active booking': (
    'इस समय चुने हुए पंडितजी की दूसरी बुकिंग है',
    'ಈ ಸಮಯದಲ್ಲಿ ಆಯ್ಕೆಮಾಡಿದ ಪಂಡಿತರಿಗೆ ಬೇರೆ ಬುಕಿಂಗ್ ಇದೆ',
  ),
  'Selected address does not belong to the chosen city': (
    'यह पता चुने हुए शहर का नहीं है',
    'ಈ ವಿಳಾಸ ಆಯ್ಕೆಮಾಡಿದ ನಗರಕ್ಕೆ ಸೇರಿಲ್ಲ',
  ),
  'There is no pending balance to confirm for this booking': (
    'इस बुकिंग में कोई रकम बाकी नहीं है',
    'ಈ ಬುಕಿಂಗ್‌ನಲ್ಲಿ ಬಾಕಿ ಇಲ್ಲ',
  ),
  'The time to pay is over. No money was taken. We are asking another Pandit.': (
    'भुगतान का समय खत्म हो गया। कोई पैसा नहीं कटा। हम दूसरे पंडितजी से पूछ रहे हैं।',
    'ಪಾವತಿಯ ಸಮಯ ಮುಗಿದಿದೆ. ಹಣ ಕಡಿತವಾಗಿಲ್ಲ. ನಾವು ಬೇರೆ ಪಂಡಿತರನ್ನು ಕೇಳುತ್ತಿದ್ದೇವೆ.',
  ),
  'This booking has changed, so it cannot be paid now. Please check its new status.': (
    'यह बुकिंग बदल गई है, इसलिए अभी भुगतान नहीं हो सकता। कृपया इसकी नई स्थिति देखें।',
    'ಈ ಬುಕಿಂಗ್ ಬದಲಾಗಿದೆ, ಆದ್ದರಿಂದ ಈಗ ಪಾವತಿಸಲಾಗದು. ದಯವಿಟ್ಟು ಅದರ ಹೊಸ ಸ್ಥಿತಿ ನೋಡಿ.',
  ),
  'You can pay the balance after the puja has started.': (
    'पूजा शुरू होने के बाद ही बाकी रकम दी जा सकती है',
    'ಪೂಜೆ ಪ್ರಾರಂಭವಾದ ನಂತರವೇ ಬಾಕಿ ಪಾವತಿಸಬಹುದು',
  ),
  'Pending balance is already paid': (
    'बाकी रकम पहले ही दी जा चुकी है',
    'ಬಾಕಿ ಈಗಾಗಲೇ ಪಾವತಿಯಾಗಿದೆ',
  ),
  'Online payment is not working right now. No money was taken. Please try again later.': (
    'ऑनलाइन भुगतान अभी काम नहीं कर रहा है। कोई पैसा नहीं कटा। कृपया बाद में कोशिश करें।',
    'ಆನ್‌ಲೈನ್ ಪಾವತಿ ಈಗ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲ. ಹಣ ಕಡಿತವಾಗಿಲ್ಲ. ದಯವಿಟ್ಟು ನಂತರ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'Booking has already been reviewed': (
    'इस बुकिंग की रेटिंग दी जा चुकी है',
    'ಈ ಬುಕಿಂಗ್‌ಗೆ ಈಗಾಗಲೇ ರೇಟಿಂಗ್ ನೀಡಲಾಗಿದೆ',
  ),
  'Only OTP-verified completed bookings can be reviewed': (
    'पूजा पूरी होने के बाद ही रेटिंग दी जा सकती है',
    'ಪೂಜೆ ಪೂರ್ಣಗೊಂಡ ನಂತರವೇ ರೇಟಿಂಗ್ ನೀಡಬಹುದು',
  ),
  'The survey opens after the puja is completed': (
    'यह सवाल पूजा पूरी होने के बाद खुलेगा',
    'ಪೂಜೆ ಪೂರ್ಣಗೊಂಡ ನಂತರ ಈ ಪ್ರಶ್ನೆ ತೆರೆಯುತ್ತದೆ',
  ),
  'A referral code has already been applied to this account': (
    'इस खाते पर रेफ़रल कोड पहले ही लग चुका है',
    'ಈ ಖಾತೆಗೆ ಈಗಾಗಲೇ ರೆಫರಲ್ ಕೋಡ್ ಅನ್ವಯಿಸಲಾಗಿದೆ',
  ),
  'Referral code not found or inactive': (
    'यह रेफ़रल कोड सही नहीं है',
    'ಈ ರೆಫರಲ್ ಕೋಡ್ ಸರಿಯಿಲ್ಲ',
  ),
  'You cannot apply your own referral code': (
    'आप अपना ही रेफ़रल कोड नहीं लगा सकते',
    'ನಿಮ್ಮದೇ ರೆಫರಲ್ ಕೋಡ್ ಬಳಸಲಾಗದು',
  ),
  'Past dates cannot be blocked': (
    'बीती हुई तारीख नहीं चुन सकते',
    'ಕಳೆದ ದಿನಾಂಕ ಆಯ್ಕೆಮಾಡಲಾಗದು',
  ),
  'Pujas can be booked up to {0} days ahead': (
    'पूजा {0} दिन आगे तक की ही बुक हो सकती है',
    'ಪೂಜೆಯನ್ನು {0} ದಿನಗಳ ಮುಂಚೆ ಮಾತ್ರ ಬುಕ್ ಮಾಡಬಹುದು',
  ),
  'Choose a time at least {0} minutes from now': (
    'पूजा का समय अब से कम से कम {0} मिनट बाद का चुनें',
    'ಈಗಿನಿಂದ ಕನಿಷ್ಠ {0} ನಿಮಿಷಗಳ ನಂತರದ ಸಮಯ ಆಯ್ಕೆಮಾಡಿ',
  ),
  'We are fully booked today. Please try again tomorrow.': (
    'आज की सभी बुकिंग भर चुकी हैं। कृपया कल फिर कोशिश करें।',
    'ಇಂದಿನ ಎಲ್ಲಾ ಬುಕಿಂಗ್‌ಗಳು ಭರ್ತಿಯಾಗಿವೆ. ದಯವಿಟ್ಟು ನಾಳೆ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
  ),
  'PIN code {0} is outside the serviceable area for {1}': (
    'पिन कोड {0} पर अभी {1} में सेवा नहीं है',
    'ಪಿನ್ ಕೋಡ್ {0} ಗೆ {1} ನಲ್ಲಿ ಇನ್ನೂ ಸೇವೆ ಇಲ್ಲ',
  ),
  'You already have an active booking ({0}) for this Puja at the same time': (
    'इसी समय इस पूजा की आपकी बुकिंग ({0}) पहले से है',
    'ಇದೇ ಸಮಯಕ್ಕೆ ಈ ಪೂಜೆಯ ನಿಮ್ಮ ಬುಕಿಂಗ್ ({0}) ಈಗಾಗಲೇ ಇದೆ',
  ),
  'This booking can no longer be cancelled.': (
    'यह बुकिंग अब रद्द नहीं हो सकती',
    'ಈ ಬುಕಿಂಗ್ ಈಗ ರದ್ದುಮಾಡಲಾಗದು',
  ),
  'The date of this booking can no longer be changed.': (
    'इस बुकिंग का समय अब नहीं बदल सकता',
    'ಈ ಬುಕಿಂಗ್‌ನ ಸಮಯ ಈಗ ಬದಲಿಸಲಾಗದು',
  ),
  'Cannot block date {0}: active booking {1} exists': (
    '{0} को छुट्टी नहीं ले सकते: बुकिंग {1} है',
    '{0} ರಂದು ರಜೆ ಹಾಕಲಾಗದು: ಬುಕಿಂಗ್ {1} ಇದೆ',
  ),
};

/// Server messages that contain a number, code or name.
const serverPatterns = [
  'This puja can be started from {0} hours before its time',
  'Pujas can be booked up to {0} days ahead',
  'Choose a time at least {0} minutes from now',
  'PIN code {0} is outside the serviceable area for {1}',
  'You already have an active booking ({0}) for this Puja at the same time',
  'Cannot block date {0}: active booking {1} exists',
];

const _paymentDown =
    'Online payment is not working right now. No money was taken. Please try again later.';

/// Server messages written for developers or staff, and what people read instead.
const serverWording = {
  'Rescheduling within 72 hours requires cancellation under policy and a new booking (or Ops exception)':
      'The date can be changed until 72 hours before the puja. After that, please cancel and book again.',
  'Start the puja before you confirm the cash':
      'Cash can be recorded only after the puja has started.',
  'This booking can no longer be cancelled':
      'This booking can no longer be cancelled.',
  'The date of this booking can no longer be changed':
      'The date of this booking can no longer be changed.',
  'The balance can be paid once the puja has started':
      'You can pay the balance after the puja has started.',
  'Booking must be PANDIT_ACCEPTED to pay advance':
      'This booking has changed, so it cannot be paid now. Please check its new status.',
  'The payment window for this booking has expired':
      'The time to pay is over. No money was taken. We are asking another Pandit.',
  'Puja must be IN_PROGRESS or COMPLETED before paying balance':
      'You can pay the balance after the puja has started.',
  'Booking must be CONFIRMED to start':
      'The puja can start only after the booking is confirmed.',
  'Booking must be IN_PROGRESS to complete':
      'The puja can be completed only after it has started.',
  'Booking must be IN_PROGRESS or COMPLETED before confirming cash balance':
      'Cash can be recorded only after the puja has started.',
  'Booking in status {0} cannot be cancelled':
      'This booking can no longer be cancelled.',
  'Bookings in status {0} cannot be rescheduled':
      'The date of this booking can no longer be changed.',
  'Daily pilot booking cap ({0}) reached for this city. Please choose another day.':
      'We are fully booked today. Please try again tomorrow.',
  'Razorpay order creation failed: {0}': _paymentDown,
  'Razorpay order creation returned {0}': _paymentDown,
  'Razorpay did not return a valid order ID': _paymentDown,
  'Payment gateway credentials are not configured': _paymentDown,
};
