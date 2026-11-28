# Release 2.2 (Android): AdMob mediation — fill the empty ad slots

Owner 28 Nov 2026: «fill the gap about the ads, with network». On 27 Nov the app asked AdMob for 933 ads and only 443 showed
(47 %); the rest came back empty or failed. 2.2 adds AdMob **mediation adapters** so each request is also offered to other ad
networks through AdMob bidding, and the best paying ad wins. The page (lib/ads.ts) is unchanged: same placements, same caps,
same «ads never block» rules.

1. Adapters (android/app/build.gradle): AppLovin 13.7.0.0, Unity 4.22.0.0, Meta Audience Network 6.22.1.0, Pangle 8.4.0.5.0,
   Mintegral 17.2.21.0 (play-services-ads 25.5 via the AdMob plugin). Pangle + Mintegral repositories in android/build.gradle.
   An adapter does nothing until its network is switched on in the AdMob console, so 2.2 is safe to ship before the setup.
2. Also in 2.2: App Links for /fun (2f16922).
3. Version: versionName 2.2, user agent `SahrahApp/2.2`.

Not compiled locally (Codemagic builds it). Check after install: an end-of-game ad still shows and closes normally; a reward
ad still gives the reward.

## The owner's steps (once, ~1 hour in total)
A. Free publisher accounts, add the Android app (package `online.geddo.sahrah`, Play link) in each:
   AppLovin MAX dashboard · Unity Ads (Unity Grow) · Meta Business → Monetization Manager (Audience Network) · Pangle · Mintegral.
B. AdMob → Mediation → «Create mediation group» × 2 (Interstitial, Rewarded), platform Android, add our existing ad units
   (including the image-only unit) → under **Bidding** «Add ad source» for each network → AdMob asks for that network's IDs
   (app ID / placement ID / SDK key from step A) → Save. Use bidding only (no waterfall lines with fixed eCPM).
C. Each network shows its app-ads.txt lines → send them to Claude to add to https://sahrah.geddo.online/app-ads.txt.
D. Codemagic → build 2.2 → Play Console: internal test, then production. Data safety: «Device or other IDs» for advertising is
   already declared; add the new ad partners if Play asks.
E. After 3–5 days: AdMob → Mediation report screenshot (match rate, eCPM per network) → we compare with 47 %.
