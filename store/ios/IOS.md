# App Store (iPhone): «سهرة وتسالي», updated 2 Dec 2026

Status: the iOS project, the Codemagic «ios-testflight» workflow and the store texts are ready. Nothing has been sent to Apple yet.
**Screenshots: `2612/phone-01…10.png`** (1290×2796, taken from live on 2 Dec 2026; `2612/sheet.jpg` shows all 10).
The older `phone-0*.png` in this folder are from Oct/Nov (old home), so don't upload them.

## 0. Decisions
- **iPhone only, no iPad** (TARGETED_DEVICE_FAMILY = 1, already set). So no iPad screenshots are needed. iPad owners can
  still install it as an iPhone app. An iPad version would need its own layout check and 13" screenshots, which isn't
  worth it for v1.
- **One screenshot size is enough:** the 6.9" slot (1290×2796). Apple scales it down for the smaller iPhones.
- **App preview video:** optional, skip for v1. Apple allows only footage from inside the app, with no hands, phones or
  outside clips, so our ad videos don't qualify as they are.
- **Language:** Arabic primary, with English as a second listing (text below).

## A. Owner's one-time setup (Apple Developer + App Store Connect, the same team as PULSE), about 30–45 min
1. developer.apple.com → Identifiers → **+** → App IDs → App → Bundle ID `online.geddo.sahrah` (explicit).
   Tick **Sign in with Apple**, **Push Notifications** and **Associated Domains**.
2. **Sign in with Apple for the website:** Identifiers → **Services IDs → +** → `online.geddo.sahrah.web`, enable Sign in with Apple,
   domain `sahrah.geddo.online`, return URL `https://sahrah.geddo.online/api/auth/apple/callback`.
3. Keys → **+** → tick **Sign in with Apple** and **Apple Push Notifications service (APNs)** → download the `.p8` (once only!)
   and put it on the laptop. Also send me the Key ID and the Team ID. I never print it. If PULSE already has an APNs key, that
   one works too: one key serves all the team's apps.
4. **Firebase** (project sahrah-3cea2) → Add app → iOS → bundle `online.geddo.sahrah` → download `GoogleService-Info.plist`
   to the laptop. Then Project settings → Cloud Messaging → Apple app → upload the APNs `.p8` from step 3.
5. **App Store Connect → Apps → + → New App**: iOS, name «سهرة وتسالي», primary language Arabic, bundle `online.geddo.sahrah`,
   SKU `sahrah`, full access. Copy **App Information → Apple ID** (a number) and send it to me. It goes into `APP_APPLE_ID`.
6. **AdMob** (optional for v1): add an **iOS app** «سهرة وتسالي», then one interstitial unit and one rewarded unit. Send the
   three ids. Without them the iPhone app shows no ads.
7. Install **TestFlight** on your iPhone.

## B. Listing (copy / paste)

**Name** (30): سهرة وتسالي
**Subtitle** (30): أسئلة وضحك وألعاب مع صحابك
**Promotional text** (170, can change any time without review):
سهرة الليلة لايف كل يوم الساعة ١٠، ضحك ١ ضد ١ مع صحابك، وألعاب زمان ثري دي. أكتر من ٣٠٠ فئة مصرية، ومن غير تسجيل.

**Description** (4000):
سهرة وتسالي هي لعبة الأسئلة والضحك المصرية اللي بتجمع الصحاب والعيلة.

🎉 فرق ضد فرق على موبايل واحد، أو كل واحد من موبايله، أو على شاشة التلفزيون.
⚡ ١ ضد ١ مع صاحبك: ابعتله لينك، أو العب مع صحاب جداد أونلاين.
🌙 سهرة الليلة: مسابقة لايف كل يوم الساعة ١٠ بالليل مع ناس من كل مصر، وسهرة نص الليل الساعة ١٢.
😂 ضحك ١ ضد ١: فوازير بمقلب، اكدب عليّا، ارسم وخمّن، ممنوع تقول، سباق الحروف، وألعاب تانية.
🎲 ألعاب زمان ثري دي: كيرم، دومينو، بصرة، النبلة، البلية، الكراسي الموسيقية، وألعاب الحارة.
📚 أكتر من ٣٠٠ فئة: الكورة، الأفلام والمسلسلات، الأكل المصري، تاريخ مصر، الأغاني، الأماكن، وحاجات زمان.
🖼️ أسئلة بأشكال مختلفة: صور، إيموجي، صح ولا غلط، أقرب رقم، خريطة، وأسئلة بالاختيارات.
📰 جورنال سهرة: كل يوم نكت وفوازير وتحدي جديد.
👥 صحابك والشلة: شوف مين أونلاين، اعزمهم بلمسة، واتكلموا في الشات.
👶 وضع أطفال بأسئلة مناسبة.

من غير تسجيل، العب على طول. ولو سجلت، سهراتك وصحابك بيتحفظوا على أي موبايل.

**Keywords** (100, commas, no spaces):
مسابقات,أسئلة,لعبة جماعية,فرق,تحدي,مصري,فوازير,كيرم,دومينو,سهرة,ضحك,trivia,quiz,party
**Support URL**: https://sahrah.geddo.online/account  (has «كلمنا»)
**Marketing URL**: https://sahrah.geddo.online
**Privacy Policy URL**: https://sahrah.geddo.online/privacy
**Category**: Games → Trivia (secondary: Games → Family)
**Copyright**: 2026 Geddo
**Price**: Free. **Availability**: all countries (Egypt + the Gulf first).

**English listing (second language):**
Subtitle: Trivia, laughs & games with friends
Description: Sahrah wa Tasali is the Egyptian trivia and party game that brings friends and family together. Play team vs
team on one phone, each on their own phone, or on the TV. Challenge a friend 1 vs 1 with a link, or play new friends online.
Join «Sahrat El Leila», a live quiz every night at 10 pm with players from all over Egypt. Laugh with 1 vs 1 party games
(riddles, bluffing, drawing, taboo, word races), and play classic street games in 3D: carrom, dominoes, cards, marbles and more.
300+ categories, many question styles (pictures, emoji, true/false, closest number, map). A kids' mode. No sign-up needed.
Keywords: trivia,quiz,party,egypt,arabic,family,friends,carrom,dominoes,riddles,game night

## C. Screenshot captions (already on the images, in this order)
| # | Screen | Headline | Line |
|---|---|---|---|
| 1 | home | سهرة أسئلة وضحك مع صحابك | فرق ضد فرق على موبايل واحد أو أونلاين |
| 2 | a picture question | أسئلة عن مصر وأيامها | صور وأكل الشارع والأفلام والكورة |
| 3 | ١ ضد ١ | ١ ضد ١ مع صاحبك | ابعتله لينك، أو العب مع صحاب جداد |
| 4 | سهرة الليلة | سهرة الليلة لايف كل يوم | مسابقة الساعة ١٠ مع ناس من كل مصر |
| 5 | ضحك ١ ضد ١ | ضحك ١ ضد ١ | فوازير، اكدب عليّا، ارسم وخمّن… وألعاب تانية |
| 6 | the games map | ألعاب زمان في موبايلك | البلي والنحلة والدومينو وألعاب تانية كتير |
| 7 | carrom mid-game | كيرم ودومينو وبصرة… ثري دي | العب ضد الكمبيوتر أو مع صاحبك |
| 8 | an emoji question | إيموجي وصح ولا غلط | كل سؤال بطريقة مختلفة |
| 9 | categories | أكتر من ٣٠٠ فئة | اختاروا اللي بتحبوه، وكل سهرة غير التانية |
| 10 | الجورنال | جورنال سهرة كل يوم | نكت وفوازير وتحديات جديدة كل يوم |
To take them again: `RAWDIR=raw-ios-2612 IOS=1 APPV=2.2 node capture.mjs https://sahrah.geddo.online ios2`, then
`RAWDIR=raw-ios-2612 OUTDIR=ios/2612 IOS=1 node compose.mjs ios2` (#7 uses the 13 Nov carrom shot in raw-ios/).

## D. Age rating questionnaire (expected result: 13+)
- Violence, sexual content, profanity, horror, drugs/alcohol/tobacco, medical: **None**.
- **Gambling** (real money): **No**. **Simulated gambling**: **No** (the card games have no bets or money; points only).
- **Contests**: **Yes, infrequent** (the Friday final of «سهرة الليلة» gives purchase vouchers to the winners: see E.3).
- **User-generated content**: **Yes** (players' questions, drawings, reels, chat). Every item is reviewed or filtered and can be reported.
- **Messaging and chat**: **Yes** (filtered: numbers, links and accounts are blocked; report + block in every chat).
- **Advertising**: **Yes** (AdMob, non-personalised) once the iOS ad ids exist.
- **Unrestricted web access**: **No** (only our own site).
- **Age assurance / parental controls**: No (the kids' mode is a feature, not a control).

## E. App Privacy (nutrition labels)
- Contact Info → **Name, Email Address**: Linked to the user · App Functionality (only when the player signs in).
- User Content → **Photos or Videos** (profile photo, reels), **Other User Content** (chat, questions, drawings): Linked · App Functionality.
- Identifiers → **User ID**: Linked · App Functionality. **Device ID**: Not linked · App Functionality + Analytics
  (+ Third-Party Advertising once AdMob is on).
- Usage Data → **Product Interaction**: Not linked · Analytics. **Advertising Data**: Not linked · Third-Party Advertising (with AdMob).
- Diagnostics → **Crash Data**: Not linked · App Functionality.
- **Tracking: No.** No ATT prompt (non-personalised ads, no IDFA).
- Audio: live voice in a game is not stored, so it is not "collected". ⚠️ Check before submitting: if any feature saves a voice
  recording on our server, add User Content → **Audio Data** (Linked · App Functionality).
- **Account deletion**: in the app («حسابي» → «امسح حسابي») + https://sahrah.geddo.online/delete-account

## F. What must change in the app before the first iPhone submission (code later, after the owner's OK)

**Native side done on branch `ios-1` (2 Dec 2026, not compiled: no Mac here; the first Codemagic build is the compile check):**
- Sign in with Apple: local plugin `ios/App/App/AppleSignInPlugin.swift`, registered by `MainViewController.swift`. The web calls
  `window.Capacitor.Plugins.AppleSignIn.authorize()` inside a tap → `{ identityToken, user, email, givenName, familyName,
  authorizationCode }` (email/names only on the first sign-in of that Apple ID, else null); rejects with code `cancel` / `error`.
  The server must check the token with audience `online.geddo.sahrah` (the app), not the web Services ID.
- `App.entitlements`: Sign in with Apple, `aps-environment` production, Associated Domains `applinks:` + `webcredentials:`
  sahrah.geddo.online. A shared https://sahrah.geddo.online/... link opens that page inside the app's web view (like Android).
- Push: Firebase Messaging (SPM package of the Xcode project, `firebase-ios-sdk` 12.x) + GoogleService-Info.plist in the build;
  the APNs token goes to Firebase and the FCM token string to the web's `registration` event, so the server sends through FCM
  as on Android. Nothing native starts at launch except `FirebaseApp.configure()` (reads the plist only).
- Info.plist: camera, photo library and save-photo texts in Arabic, Google's 50 AdMob SKAdNetwork ids, Arabic as the app's
  language (CFBundleDevelopmentRegion `ar`). Version 1.0.0 (build number = TestFlight latest + 1 by Codemagic).
- External links (WhatsApp etc.) already leave the web view: Capacitor iOS opens any page outside sahrah.geddo.online with the
  system (no WKAppBoundDomains, `limitsNavigationsToAppBoundDomains` not needed).

**Still waiting (owner / web):**
- **APNs key → Firebase:** Firebase → Project settings → Cloud Messaging → Apple app `online.geddo.sahrah` → upload the APNs `.p8`
  (+ Key ID, Team ID 8G22454GKU). Until then the iPhone shows the permission prompt but gets no token (`registrationError`).
- **AdMob iOS ids** (A.6): Info.plist `GADApplicationIdentifier` is still Google's TEST id; replace it + the web's iOS units.
- **`/.well-known/apple-app-site-association`** on the site (web deploy): `applinks` with the same paths as the Android list,
  and `webcredentials` for app id `8G22454GKU.online.geddo.sahrah`. Without it links open in Safari, nothing breaks.
- The web side of items 1–3 (Apple button, hiding Google Play mentions on iPhone, prize rules line).

Apple checks these and Google doesn't. Each one is a common reason for rejection.
1. **Sign in with Apple (4.8):** we offer Google sign-in, so an «كمّل بآبل» button is required (web + app). This is the biggest piece.
2. **No mention of Google Play / Android inside the iPhone app (2.3.10).** Today the app shows these to iPhone users in the app:
   the install cards (AppInstall «نزّل من جوجل بلاي», AppSoon), the update cards (AppUpdate, ForceUpdate «حدّثها من Google
   Play»), MicHelp, «⭐ قيّمنا على جوجل بلاي» (RateRow, and the support message in Messages), and the terms page line about
   «تطبيق أندرويد». On iPhone they are hidden, or point to the App Store / Apple's in-app rating (the plugin is already in the app).
3. **The Friday prizes (5.3):** the rules must be inside the app (the /prizes page), with one line saying that Apple is not a
   sponsor and has nothing to do with the contest, and the prizes are ours. No entry fee, nothing bought to take part (true today).
4. **Notifications on iPhone:** GoogleService-Info.plist + the APNs key in Firebase + the Push entitlement. The server already
   sends through FCM, so nothing changes there.
5. **Links open the app (owner rule 30 Nov):** an `apple-app-site-association` file on the site and the Associated Domains
   entitlement, with the same paths as the Android App Links list.
6. **Permission texts (Arabic) in Info.plist:** microphone (already there), camera + photo library (profile photo, reels upload).
   Without them the app crashes the moment someone picks a photo, and Apple rejects it.
7. **AdMob iOS:** the app id + units (A.6), the SKAdNetwork list in Info.plist, non-personalised ads only (so no ATT prompt).
8. **"Just a website" (4.2):** native push, Apple sign-in, the splash/offline screen and haptics answer most of it. Keep the
   review notes below. If they still refuse, we reply as we did for PULSE.
9. Already OK: account deletion in the app, report + block in chat, no purchases (3.1.1), export compliance (HTTPS only).

## G. App Review notes (paste in "App Review Information → Notes")
سهرة وتسالي is an Egyptian party trivia game. No login is needed: open the app and tap «العب» to start a team game on one
phone, or «١ ضد ١» to play a friend. Optional sign-in (Apple / Google / email) saves games and enables friends and chat.
A live quiz («سهرة الليلة») runs every night at 10 pm Cairo time (UTC+2); outside that time the page shows a countdown.
Chat is filtered (phone numbers, links and accounts are blocked) and every chat and user post has report and block.
The Friday final gives vouchers to the top players; it is free to enter, sponsored by us, and Apple is not involved.
Content is our own; the app is the native client of our service at sahrah.geddo.online, with native push notifications,
Sign in with Apple, offline handling and native navigation.
Demo: no special account needed.

## H. Release
1. I push the tag `ios-v1.0.0`. Codemagic builds it and the build reaches TestFlight by itself (~30 min, plus Apple's processing).
2. You try it on your iPhone from TestFlight.
3. App Store Connect → the version → pick the build, upload the 10 screenshots, paste the texts → **Submit for Review**.
4. Review usually takes 1–3 days. If it's rejected, send me Apple's message: I fix it and we resubmit.
