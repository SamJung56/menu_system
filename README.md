# TableFlow — Integrated Restaurant Operations & Reservation Platform (Seongsudong Seokgalbi)

> **Group:** KOSPI  
> **Course:** Web / Cross-Platform Application Development  
> **Author / Submitted By:** 410855471 鄭聖雨 (Seongwoo Jung)  
> **Target Architecture:** Web Browser + Electron Desktop (IPC) + Android (Flutter) + Node.js REST API + MySQL

---

## 1. Project Overview
* **Title:** TableFlow — Integrated Restaurant Operations, Reservation, and POS Web Application (Applied to *Seongsudong Seokgalbi*)
* **Goal & Motivation:** Small and mid-sized restaurants frequently rely on disconnected tools—paper waitlists, manual spreadsheets, and standalone terminals—which causes front-of-house bottlenecks and delayed operational reporting. **TableFlow** unifies customer bookings and administrative workflows across **Browser (Web), Electron (Desktop), and Android (Mobile/Flutter)** through a single Node.js + MySQL backend server.
* **Key Features Implemented:**
  * **Real-Time Multi-Platform Reservation Synchronization:** Reservations created on one client (Customer Flutter App, Browser, or Electron) are persisted in MySQL and reflected across all clients.
  * **Reservation Policy Enforcement:** Same-day reservations are disabled (`tomorrow` onwards only) across both Customer and Admin views to prevent last-minute no-shows.
  * **Multilingual Support (i18n):** Real-time switching between **Korean (`ko`), English (`en`), Traditional Chinese (`zh`), and Japanese (`ja`)** without breaking shared database status values (`대기중`, `확정`, `완료`, `취소`).
  * **Desktop Integration (Electron):** Chromium-based desktop client connected to `http://127.0.0.1:3000` (designed to support Electron IPC audit logging and local report exports as specified in `docs/SPECIFICATIONS.md`).

---

## 2. Contributors & Workflow
* **Team:** KOSPI (`410855471 鄭聖雨`)
* **Workflow:** Managed via standard Git branching and commits (`main` branch).

---

## 3. Repository Structure
```text
├── README.md                                  # Project overview, build & run guide
├── .gitignore                                 # Excludes node_modules/, build/, .gradle/, .dart_tool/
├── docs/
│   ├── SPECIFICATIONS.md                      # Functional requirements & REST API specification
│   └── presentation.pdf                       # Presentation slides (pitch deck)
├── server_src/
│   └── seokgalbi-server/                      # Node.js (Express) + MySQL server & static web UI
├── electron_src/
│   └── seokgalbi-electron/                    # Electron desktop client
└── android_src/
    └── seokgalbi-app/                         # Flutter / Android mobile project (Customer & Admin)
```

---

## 4. Prerequisites & Build Tools
* **Node.js v24** (for the backend server and Electron client)
* **Android Studio** (for building/running the Android Emulator client)
* **MySQL 8.x** (local relational database server)
* **Flutter SDK** (for building/running the Flutter-based Android / Web client)

### MySQL Database Setup
Log into MySQL and execute the following SQL script:
```sql
CREATE DATABASE seokgalbi_db;
USE seokgalbi_db;

CREATE TABLE reservations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  guests INT NOT NULL,
  time VARCHAR(20) NOT NULL,
  date DATE NOT NULL,
  notes TEXT,
  status VARCHAR(20) DEFAULT '대기중',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```
> Update the `password` field in `server_src/seokgalbi-server/server.js` to match your local MySQL password before starting the server.

---

## 5. How to Build & Run

### A. Backend Server & Browser Client (`http://127.0.0.1:3000`)
```bash
cd server_src/seokgalbi-server
npm init -y
npm install express mysql2 cors
node server.js
```
* Once running, open a web browser and go to **`http://127.0.0.1:3000`**.

### B. Electron Desktop Client (`http://127.0.0.1:3000`)
Open a new terminal window and run:
```bash
cd electron_src/seokgalbi-electron
npm install
npm start
```
* The Electron window loads **`http://127.0.0.1:3000`** and synchronizes with the backend every 5 seconds.

### C. Android / Flutter App Client
1. **Android Emulator (`http://10.0.2.2:3000`):**
   * Open `android_src/seokgalbi-app/` in Android Studio.
   * Ensure `android/app/src/main/AndroidManifest.xml` contains:
     ```xml
     <uses-permission android:name="android.permission.INTERNET" />
     ```
     and `android:usesCleartextTraffic="true"` inside the `<application>` tag.
   * Run on the Android Emulator.
2. **Flutter Web (Chrome) (`http://127.0.0.1:3000`):**
   ```bash
   cd android_src/seokgalbi-app
   flutter run -d chrome
   ```
   * The app automatically switches API URLs between `127.0.0.1:3000` (Web/Windows/iOS) and `10.0.2.2:3000` (Android Emulator).

---

## 6. API Endpoints Summary
| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/api/reservations` | Retrieve all reservations (supports optional `?date=YYYY-MM-DD`) |
| `POST` | `/api/reservations` | Create a new reservation (`name`, `guests`, `time`, `date`, `notes`, `status`) |
| `PATCH` | `/api/reservations/:id/status` | Update reservation status (`대기중`, `확정`, `완료`, `취소`) |
| `DELETE` | `/api/reservations/:id` | Delete a reservation record by ID |

*(For the full TableFlow platform specification including Auth, Menus, Waitlist, Payroll, and Electron IPC channels, see `docs/SPECIFICATIONS.md`.)*

---

## 7. Presentation Video
> *Replace `YOUR_VIDEO_URL_HERE` below with your uploaded YouTube / Google Drive / Panopto video link.*

[![TableFlow - KOSPI Presentation Video](https://via.placeholder.com/640x360.png?text=TableFlow+Presentation+Video)](https://[drive.google.com/file/d/12-dZ_qT6-Zj5Y4BQ4G3xFmTKnwrOaO-J/view?usp=sharing])
