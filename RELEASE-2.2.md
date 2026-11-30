# Release 2.2 (Android): AdMob mediation — fill the empty ad slots

Owner 28 Nov 2026: «fill the gap about the ads, with network». On 27 Nov the app asked AdMob for 933 ads and only 443 showed
(47 %); the rest came back empty or failed. 2.2 adds AdMob **mediation adapters** so each request is also offered to other ad
networks through AdMob bidding, and the best paying ad wins. The page (lib/ads.ts) is unchanged: same placements, same caps,
same «ads never block» rules.

1. Adapters (android/app/build.gradle): **Unity 4.22.0.0 and Mintegral 17.2.21.0 only** (owner 29 Nov 2026: start with two, lighter app;
   AppLovin, Meta and Pangle taken out, easy to add back in a later version). play-services-ads 25.5 via the AdMob plugin.
   Partners with no SDK (Index Exchange, PubMatic, Adagio) need no adapter: they are accepted inside AdMob.
2. Also in 2.2 (owner 30 Nov: every link and notification opens the app): App Links for /fun /news /shop /account /study /draw-live /i/ /first
   /rate /my-cats /kg /quiz, and a tapped notification opens its page at once when the app was closed (MainActivity openPush). Check on a phone:
   app closed → tap a notification → its page; app open in a room → tap the «دخل! ارجع نبدأ» notification → no reload.
3. Version: versionName 2.2, user agent `SahrahApp/2.2`.

Not compiled locally (Codemagic builds it). Check after install: an end-of-game ad still shows and closes normally; a reward
ad still gives the reward.

## The owner's steps (once, ~1 hour in total)
A. No account needed: AdMob → Mediation → Bidding sources → «Set up ad source» → Index Exchange, PubMatic, Adagio: accept each agreement
   (approval about 2 working days).
B. Free accounts: Unity (Unity Grow / Monetization) and Mintegral; add the Android app there (package `online.geddo.sahrah`). Then in
   AdMob: Bidding sources → Set up ad source for both, and «Create mediation group» × 2 (Interstitial, Rewarded), Android, our existing ad
   units (with the image-only one) → Bidding ad sources → Add ad source for each → paste that network's IDs → Save. Bidding only.
   Also AdMob → Privacy & messaging: add the partners to the ad-partner lists.
C. Each network shows its app-ads.txt lines → send them to Claude to add to https://sahrah.geddo.online/app-ads.txt.
D. Codemagic → build 2.2 → Play Console: internal test, then production. Data safety: «Device or other IDs» for advertising is
   already declared; add the new ad partners if Play asks.
E. After 3–5 days: AdMob → Mediation report screenshot (match rate, eCPM per network) → we compare with 47 %.
