# NightExplores WhatsApp සම්බන්ධ කරන ආකාරය

## A. Button එක click කළාම admin සමඟ chat කිරීම (සරලම ක්‍රමය)
1. `config/whatsapp.php` file එකේ අංකය environment variable `WHATSAPP_ADMIN_NUMBER` එකෙන් කියවයි.
2. Hosting control panel එකේ Environment Variables තිබේ නම් `WHATSAPP_ADMIN_NUMBER` නමින් variable එකක් සාදන්න.
3. Value එකට රටේ code සමඟ අංකය පමණක් දාන්න. උදා: `94771234567` (මෙය උදාහරණයක් පමණි; ඔබගේ admin number එක යොදන්න). `+`, spaces, hyphens දාන්න එපා.
4. Environment variables support නොකරන shared hosting එකක් නම් `config/whatsapp.php` හි `$neNumber = getenv('WHATSAPP_ADMIN_NUMBER') ?: '';` යන line එක ඔබගේ අංකය return කරන ලෙස වෙනස් කරන්න. උදා: `$neNumber = '94771234567';`.
5. File එක save කර website එකේ ඕනෑම page එකක් refresh කර WhatsApp button එක click කරන්න. WhatsApp app/Web එකේ admin chat එක සහ pre-filled message එක විවෘත වේ. User විසින් Send ඔබන්න ඕනෑ. මෙය button click එකෙන් message එක නිහඬව auto-send කරන ක්‍රමයක් නොවේ.
6. අංකය WhatsApp account එකකට සම්බන්ධ බව තහවුරු කරන්න.

## B. Booking එක submit කළ විට adminට automatic notification (Meta Cloud API)
`wa.me` link එකෙන් userට chat එක විවෘත කළ හැකි නමුත් website එකට user වෙනුවෙන් message එක auto-send කළ නොහැක. Booking auto-notification සඳහා official WhatsApp Business Platform/Cloud API අවශ්‍යයි.

1. Meta for Developers (`https://developers.facebook.com/`) වෙත ගොස් app එකක් සාදා WhatsApp product එක add කරන්න.
2. WhatsApp > API Setup තුළ test phone number, Phone Number ID සහ access token ලබාගෙන test recipient number එක verify කරන්න.
3. Test message එකක් API Setup වලින් යවා delivery තහවුරු කරන්න.
4. Production සඳහා Meta Business Portfolio එක, WhatsApp Business Account එක සහ admin recipient number එක සකස් කර අවශ්‍ය business verification/phone registration සම්පූර්ණ කරන්න.
5. WhatsApp Manager තුළ admin booking notification සඳහා utility template එකක් සාදා Meta approval ලබාගන්න. Template parameters booking ID, customer name, phone, email, activity, date/time, vehicle, guest count සහ total price වැනි fields වලට ගැළපෙන්න ඕන.
6. Server-side environment variables ලෙස `WHATSAPP_ADMIN_NUMBER`, `WHATSAPP_PHONE_NUMBER_ID`, `WHATSAPP_ACCESS_TOKEN`, `WHATSAPP_TEMPLATE_NAME` සහ `WHATSAPP_TEMPLATE_LANGUAGE` secure ලෙස set කරන්න. Token එක PHP/JavaScript front-end code එකට හෝ public Git repository එකකට දාන්න එපා.
7. Booking submit වූ පසු server-side PHP code එකෙන් official Graph API `/{PHONE_NUMBER_ID}/messages` endpoint එකට approved template payload එක යවන්න. API errors server log එකේ පමණක් log කරන්න; access token log කරන්න එපා.
8. Test booking එකක් දමා database booking එක save වූ බවත් adminට WhatsApp template message එක ලැබුණු බවත් තහවුරු කරන්න. API failure වුණත් booking එක delete/rollback නොවිය යුතුයි.

**මෙම package එකේ දැනට:** fixed WhatsApp chat button එක සහ direct-chat URL setup එක සකස් කර ඇත. Meta API credentials/template approval ලබා නොදුන් නිසා Cloud API auto-notification එක live ලෙස activate කර හෝ verify කර නැත. Credentials මෙහි ZIP එකට ඇතුළත් නොකරන්න.


## අලුත් WhatsApp icon සහ Admin visibility
- WhatsApp icon එක දැන් පමණක් පෙන්වයි; පහළ දකුණු පැත්තේ හැම page එකකම පාවෙමින් (floating) පෙනෙන අතර මෘදු pulse animation එකක් ඇත. Hover කළ විට “Message admin” පෙනේ.
- `config/whatsapp.php` තුළ `WHATSAPP_ADMIN_NUMBER` environment variable එක සකසන්න, නැතිනම් එහි අදාළ `$neNumber` අගයට ඔබගේ admin WhatsApp අංකය country code සමඟ digits පමණක් දාන්න (උදා: `9477XXXXXXX`; `+`, spaces නොදාන්න).
- Public footer එකේ Admin Login link එක සාමාන්‍ය visitorsලාට නොපෙන්වයි. Admin role එකෙන් login වූ විට පමණක් Admin Panel link එක පෙනේ. Admin URLs සඳහා login/role guard පවතී.
- WhatsApp icon එක click කළ විට admin අංකයට pre-filled chat එකක් විවෘත වේ; පණිවිඩය යැවීමට WhatsApp තුළ Send ඔබන්න. අංකය සකස් නොකළහොත් direct chat වැඩ නොකරයි.
