# Daily Grind Cafe — Flutter Billing App

A clean two-screen Flutter POS & Cafe Billing application built for **Mobile Application Development (SE-436)**.

## Features
- **Category Filtering:** Switch between `All`, `Coffee`, `Bakery`, and `Drinks`.
- **Live Item Search:** Toggleable search bar in the `AppBar` for instant item filtering.
- **Interactive Quantity Controls:** Increment (`+`) and decrement (`-`) item quantities with real-time state updates (`setState`).
- **Live Bill Calculation:** Automatically computes `Subtotal`, `Tax (8%)`, and `Grand Total`.
- **Receipt Generation:** Navigates to `ReceiptScreen` via `Navigator.push` displaying ordered items, itemized totals, payment summary, barcode, and `New Order` reset (`Navigator.pop`).

## UI Screenshots

| New Bill Screen | Receipt Screen |
| :---: | :---: |
| <img src="screenshots/new_bill_ui.png" width="260" alt="New Bill UI" /> | <img src="screenshots/receipt_ui.png" width="260" alt="Receipt UI" /> |

## Demo Video (2x Speed Walkthrough)
- [Watch / Download 2x Walkthrough Video (MP4)](demo/Daily_Grind_Cafe_Demo_2x.mp4)

## Project Structure
- `lib/main.dart` — App entry point launching `NewBillScreen`.
- `lib/models/menu_item.dart` — `MenuItem` data model (`name`, `category`, `price`, `quantity`, `icon`).
- `lib/screens/new_bill_screen.dart` — Main ordering & billing screen (`StatefulWidget`).
- `lib/screens/receipt_screen.dart` — Receipt preview & order reset screen (`StatelessWidget`).

## Running the App
```bash
flutter pub get
flutter run
```
