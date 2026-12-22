# FireSOSS

**Share a location by SMS, find nearby fire stations and review past SOS events.**

Android · Flutter 3.44.4 · Dart 3.12 · Material 3 · **v1.0.0 prototype**

## Project Overview

FireSOSS is a Thai-language Android prototype for moments when describing a location over the phone is difficult. After the user confirms an SOS, the app requests their position and records the event on the device. The user can then choose a contact and review a Thai SMS draft with a Google Maps link before sending it.

FireSOSS เป็นแอปต้นแบบสำหรับ Android ที่ช่วยเตรียมข้อความขอความช่วยเหลือพร้อมพิกัด ค้นหาสถานีดับเพลิงใกล้เคียง และเปิดดูตำแหน่งที่เคยกด SOS ย้อนหลังได้

> [!IMPORTANT]
> **For demonstration only.** Confirming SOS saves a local entry. It does not notify emergency services or send a message. The SOS call button is disabled by default.
>
> แอปนี้ใช้สาธิตเท่านั้น การกด SOS จะบันทึกเหตุการณ์ในเครื่อง ผู้ใช้ต้องกดส่งข้อความเองในแอป SMS

## Screenshots

<table>
  <tr><th>SOS home</th><th>After confirmation</th><th>Nearby stations</th></tr>
  <tr>
    <td align="center"><a href="Docs/images/home.png"><img src="Docs/images/home.png" width="235" alt="Thai SOS home screen with the red SOS button and location panel"></a></td>
    <td align="center"><a href="Docs/images/sos.png"><img src="Docs/images/sos.png" width="235" alt="Location dialog with options to close, draft an SMS or call"></a></td>
    <td align="center"><a href="Docs/images/stations.png"><img src="Docs/images/stations.png" width="235" alt="Demo station list with distance, map and phone buttons"></a></td>
  </tr>
</table>

<details>
<summary><strong>Emergency contacts and SOS history</strong></summary>

<table>
  <tr><th>Saved contacts</th><th>Event history</th></tr>
  <tr>
    <td align="center"><a href="Docs/images/contacts.png"><img src="Docs/images/contacts.png" width="235" alt="Saved emergency contacts with add, call and delete controls"></a></td>
    <td align="center"><a href="Docs/images/history.png"><img src="Docs/images/history.png" width="235" alt="Time-stamped SOS entries with map shortcuts"></a></td>
  </tr>
</table>

</details>

These screenshots come from the original FireSOSS presentation. Phone numbers and coordinates are masked. The station names in the screenshot are sample data. The public source shows an empty state when a search returns no data.

## Features

| Screen | What the user can do |
| --- | --- |
| **SOS** | Confirm or cancel the action, check the location and prepare an SMS. If no position is available, the draft says the location is unknown. |
| **Contacts** | Add or remove a name and phone number, select an SMS recipient or start a call. |
| **History** | Review events in reverse chronological order, open a saved map pin or clear the log. |
| **Stations** | Search OpenStreetMap within 100 km, compare straight-line distances and open a station in Google Maps. A call button is available when the result includes a phone number. |

## Tech Stack

| Technology | Role |
| --- | --- |
| Flutter, Dart and Material 3 | Thai interface, animated SOS button and four-tab navigation |
| Kotlin and Flutter MethodChannel | Android calling intent with a dialer fallback |
| geolocator and permission_handler | Location requests, distance calculations and phone permission |
| http and [OpenStreetMap Overpass](https://wiki.openstreetmap.org/wiki/Overpass_API) | Nearby fire station queries |
| url_launcher | SMS composer, phone dialer and map links |
| shared_preferences | Local contact and SOS history storage |

## Project Structure

```text
FireSOSS/
├── android/                 Android project and Kotlin call handler
├── Docs/images/             Screenshots with private data masked
├── lib/
│   ├── main.dart            App theme and navigation
│   ├── home_screen.dart     SOS confirmation and SMS draft
│   ├── contacts_screen.dart Emergency contact list
│   ├── log_screen.dart      SOS history
│   ├── stations_screen.dart Nearby stations
│   ├── places_service.dart  Station search providers
│   ├── location_helper.dart Location and distance calculations
│   ├── actions_helper.dart  Calls, SMS and maps
│   ├── models.dart          Contact, event and station models
│   └── storage.dart         Local persistence
├── test/                    Storage, SOS and station search tests
└── pubspec.yaml             Flutter dependencies
```

## Run on Android

Use Flutter **3.44.4** with Dart **3.12.2**, JDK **17**, Android SDK Platform **37** and an Android device or emulator. Run `flutter doctor` to check the toolchain.

```bash
git clone https://github.com/queyyz/FireSOSS.git
cd FireSOSS
flutter pub get
flutter run
```

OpenStreetMap works without a Google API key. To explore the SOS flow, use an emulator with a simulated location. Tap **SOS** and select **ยกเลิก** to cancel, or **ยืนยันแจ้งเหตุ** to record an event. Review the draft without sending it.

### Checks and Android build

```bash
flutter analyze
flutter test
flutter build apk --debug
```

The debug APK is generated at `build/app/outputs/flutter-apk/app-debug.apk`. This repository distributes source only.

## Privacy and Limitations

- The app stores contacts and history on the device. Station queries send coordinates to the search provider. Opening a map or SMS draft passes the selected data to another app.
- A location request can fall back to the last known position. Review the pin before sharing. Distances are estimates, and a missing result can mean that the service is unavailable.
- The SOS call button requires a local `SOS_TEST_NUMBER` build setting. Contact and station buttons can place real calls on supported devices. Use only controlled test numbers for demonstrations. Never commit personal phone numbers or API keys.
- The Android project uses development signing. Physical-device calling, GPS accuracy and SMS delivery need separate verification.

Station data © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) · [GitHub profile @queyyz](https://github.com/queyyz)
