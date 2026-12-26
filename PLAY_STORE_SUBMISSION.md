# Publishing Mauzo360 to Google Play

## 1. Create a Play Console account (only Oscar can do this)
1. Go to https://play.google.com/console/signup and sign in with a Google account.
2. Pay the one-time **$25 USD** registration fee.
3. Fill in the developer profile (can be your name or "FLX").

## 2. Generate an upload keystore (one-time, keep it forever)
This is the key that proves every future update really comes from you. Losing it
means you can never update this app again under the same listing, so keep a
backup somewhere safe (not just in this repo).

```
keytool -genkeypair -v -keystore upload-keystore.jks -alias mauzo360 \
  -keyalg RSA -keysize 2048 -validity 10000
```
It will ask for a keystore password, your name, organization, etc. - any
answers are fine, they're not shown to users.

## 3. Add it to GitHub Actions as secrets (never commit the keystore itself)
In the `mauzo360-android` repo on GitHub: **Settings > Secrets and variables >
Actions > New repository secret**, add:
- `ANDROID_KEYSTORE_BASE64` - run `base64 -w0 upload-keystore.jks` and paste the output
- `ANDROID_KEYSTORE_PASSWORD` - the keystore password you set
- `ANDROID_KEY_ALIAS` - `mauzo360` (matches the `-alias` above)
- `ANDROID_KEY_PASSWORD` - usually the same as the keystore password

Once these exist, every push to `main` will produce a properly-signed
`app-release.aab` in the workflow's build artifacts.

## 4. Create the app in Play Console and submit
1. **Play Console > Create app**, name "Mauzo360", default language English or Swahili.
2. **Production > Create new release**, upload the `.aab` from the GitHub Actions
   artifact (or download it there and re-upload).
3. Fill in the store listing: short/full description, icon (512x512), feature
   graphic (1024x500), at least 2 phone screenshots, privacy policy URL,
   content rating questionnaire, target audience, data safety form (this app
   sends business data - sales, customers, stock - to your own flxmauzo360.co.tz
   servers; the data safety form should say so).
4. Submit for review - first review usually takes a few days to a week.

## What this app actually is
A thin native Android shell (splash screen, status bar, back-button handling,
file-upload support) around a WebView that loads flxmauzo360.co.tz - the exact
same POS app used on desktop. There's no separate Android codebase to keep in
sync; any change pushed to the web app shows up here automatically the next
time the app loads.
