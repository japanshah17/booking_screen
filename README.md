# District Booking Screen — Flutter clone

This repository contains a small Flutter app that clones a "district" style booking screen used for movie or event seat selection. The app implements a picture-in-picture (PIP) seating panel, interactive seat selection, pinch-to-zoom, horizontal panning, and a static price row.

## What this demo shows

- A scrollable/zoomable seating map that you can pan left and right.
- Pinch-to-zoom to inspect seat clusters (zoom in / out smoothly).
- Tap seats to select or deselect them; selected seats update total and visuals.
- A PIP overlay that can appear on interaction showing a compact view of the seating and booked seats.
- A static price/legend row that remains visually anchored while the seating area pans beneath it.

This project is intentionally small and focused on UI interaction patterns for booking screens.

## Packages used

- `mobx` ^2.5.0 — State management library using observables, actions and reactions. Used to model seat selection, booked seats and PIP visibility/state.
- `flutter_mobx` ^2.3.0 — Flutter bindings for MobX. Provides `Observer` widgets to rebuild parts of the UI when observable state changes.
- `mobx_codegen` ^2.7.0 — Code generation helper for MobX stores. Works with `build_runner` to generate store boilerplate from annotated classes (keeps store code concise).
- `cupertino_icons` ^1.0.8 — Icon pack for platform-consistent UI icons (used in buttons/controls where appropriate).

How these packages helped

- MobX + flutter_mobx: made it easy to keep UI reactive. For example, when the user selects or deselects a seat, the observable seats collection updates; only the seat widgets and the total price row that depend on that state rebuild.
- mobx_codegen + build_runner: reduced manual boilerplate for store classes (observable fields, computed properties and actions). This keeps state classes easy to reason about and maintain.

## How it looks (screenshots)

### 1) Overview — full seating map
<br />

<img src="https://github.com/user-attachments/assets/a2169d20-fb37-40c4-abfd-be47e909c5ee" alt="booking-app_3" width="300" height="600" style="border-radius:12px;"/>

<br />

### 2) Zoomed-in view (pinch to zoom)

<br />

<img src="https://github.com/user-attachments/assets/6018ed73-49cf-4be0-b751-f849164172c9" alt="booking-app_4" width="300" height="600" style="border-radius:12px;"/>

<br />

### 3) PIP overlay showing seat status and bookings

<br />

<img src="https://github.com/user-attachments/assets/648073fc-3dd5-4a52-b7f9-ee2789a2b0d2" alt="booking-app_1" width="300" height="600" style="border-radius:12px; margin-right:10px;"/>
<img src="https://github.com/user-attachments/assets/08666eed-0b7d-4bf7-aabb-eeb61a781c25" alt="booking-app_2" width="300" height="600" style="border-radius:12px;"/>

<br />

## Video


https://github.com/user-attachments/assets/f4c4e1ef-4bce-494c-ad29-2ad53f08c83c



## Controls / UX

- Pinch to zoom the seating map.
- Drag horizontally (or vertically) to pan around the seating map — the selected seat state persists while panning.
- Tap a seat to toggle selection. Booked seats are disabled.
- A static price/legend row at the top or bottom stays fixed so users can always see pricing while interacting.
- A PIP (picture-in-picture) overlay can be toggled (or automatically shown) on seat selection to provide a condensed overview.

## How state is modeled (high level)

- Seat: id, row, column, status (available / selected / booked), price.
- Seats collection: stored in a MobX store with observable list and computed total price.
- UI updates use `Observer` widgets to rebuild only where necessary.

## Run locally

1. Ensure Flutter is installed and configured for your platform (macOS, iOS simulators, Android).
2. Get dependencies:

```bash
flutter pub get
```

3. Generate MobX store code (if you edit stores):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app on a device or simulator:

```bash
flutter run
```

## Files of interest

- `lib/movie booking/booking_screen.dart` — main booking screen UI and interaction wiring.
- `lib/movie booking/seat_status.dart` — seat rendering and status visuals.
- `lib/movie booking/store/` — MobX store(s) (seat lists, selection logic, PIP state).
- `lib/movie booking/widgets/` — reusable UI widgets (seat widget, pip overlay, legend row).

## Notes & assumptions

- This README documents the UI and the packages used. The current project is a UI-focused demo (no network/backend integration). Booked seats are represented by static data or local state.
- If you plan to connect a backend, consider converting the MobX store to fetch seat maps and keep the same observable-driven UI.
