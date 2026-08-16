# 🐄 CowGuard Mobile Application

![CowGuard](/img.png)

**CowGuard Mobile** is a Flutter-based mobile application developed for the **CowGuard Smart Livestock Monitoring System**. The application provides farmers with a convenient mobile interface to monitor and manage livestock in real time.

The mobile application works together with the existing CowGuard IoT infrastructure, allowing users to view live cattle locations, monitor farm boundaries, check livestock and device status, and receive important alerts directly from an Android device.

---

## 📋 About the Project

CowGuard is an **IoT-based Smart Livestock Monitoring System** designed to help farmers monitor cattle and prevent livestock from leaving a defined farm area.

Each cow can be equipped with a GPS and LoRa-based tracking device. The tracker collects location and device information and sends the data through the LoRa communication network to an ESP32-based base station.

The received data is then transmitted through MQTT to the CowGuard backend and stored in **Firebase Realtime Database**.

The Flutter mobile application connects to this Firebase data and provides farmers with a real-time view of their livestock.

```text
Cow GPS Tracker
      ↓
   LoRa 433 MHz
      ↓
 ESP32 Base Station
      ↓
   MQTT / HiveMQ
      ↓
 Node.js Backend
      ↓
Firebase Realtime Database
      ↓
   CowGuard Flutter App
```

---

## 📱 Mobile Application Features

### 🏠 Dashboard

The dashboard provides a quick overview of the farm and livestock status.

Users can view:

* Total number of cows
* Cows currently inside the farm boundary
* Cows outside the boundary
* Online and offline devices
* Low-battery livestock devices
* Important livestock alerts
* General farm monitoring information

---

### 🗺️ Live Map

The **Live Map** provides real-time visualization of livestock locations.

Users can:

* View the farm boundary
* View individual cow locations
* Monitor cow movement
* Identify cows outside the permitted area
* Interact with the map
* View livestock location information

The map is synchronized with the latest livestock data received through Firebase.

---

### 📍 Geofence Monitoring

CowGuard uses a defined geographical boundary around the farm to determine whether cattle are inside or outside the permitted area.

The application calculates the livestock position against the farm boundary and identifies:

* 🟢 Cows inside the boundary
* 🔴 Cows outside the boundary

This allows farmers to quickly identify livestock that may have moved outside the farm.

---

### 🚨 Alerts

The application provides visual alerts for important livestock conditions.

Examples include:

* Cow outside the farm boundary
* Low battery
* Offline tracking device
* Other livestock monitoring conditions

This helps farmers respond quickly when an abnormal condition occurs.

---

### 🔋 Battery Monitoring

The application displays the battery status of livestock tracking devices.

Farmers can identify devices with low battery levels and take appropriate action before the tracker stops transmitting data.

---

### 📡 Device Monitoring

The application allows users to monitor the status of livestock tracking devices.

Device information can include:

* Device ID
* Assigned cow
* Battery level
* Online/offline status
* Last received data
* GPS information

---

### 🐄 Livestock Management

The application provides information about individual cattle being monitored by the system.

Users can view relevant information such as:

* Cow name
* Cow ID
* Tracking device
* Current location
* Battery level
* Device status
* Boundary status

---

### 📐 Farm Boundary Information

The application displays information about the configured farm boundary.

This includes:

* Number of boundary points
* Number of cows inside
* Number of cows outside
* Estimated boundary area

The estimated area can be displayed in both:

* Acres
* Square meters (m²)

---

### 🔄 Real-Time Synchronization

The application uses **Firebase Realtime Database** to receive the latest livestock information.

When new livestock data is received by the backend and stored in Firebase, the mobile application can update the displayed information without requiring the user to manually reload the entire application.

---

## 🔗 Integration with CowGuard IoT System

The Flutter application is one part of the complete CowGuard ecosystem.

```text
┌─────────────────────────────┐
│     GPS + LoRa Tracker      │
│        Attached to Cow      │
└──────────────┬──────────────┘
               │
               │ LoRa 433 MHz
               ▼
┌─────────────────────────────┐
│      ESP32 Base Station     │
└──────────────┬──────────────┘
               │
               │ MQTT
               ▼
┌─────────────────────────────┐
│       HiveMQ Cloud          │
└──────────────┬──────────────┘
               │
               ▼
┌─────────────────────────────┐
│       Node.js Backend       │
└──────────────┬──────────────┘
               │
               │ Firebase Admin SDK
               ▼
┌─────────────────────────────┐
│ Firebase Realtime Database  │
└──────────────┬──────────────┘
               │
               ▼
┌─────────────────────────────┐
│      CowGuard Flutter       │
│       Mobile Application    │
└─────────────────────────────┘
```

The Flutter application does **not directly communicate with the LoRa trackers or MQTT broker**. The backend and Firebase layer handle communication between the IoT system and the mobile application.

---

# 🛠️ Technologies Used

## Flutter

**Flutter** is used as the main framework for developing the mobile application.

It provides:

* Cross-platform UI development
* Responsive layouts
* Reusable widgets
* Fast development
* Native Android performance

---

## Dart

**Dart** is used as the programming language for the Flutter application.

It is used to implement:

* UI components
* Application logic
* State management
* Data processing
* Firebase integration

---

## Provider

**Provider** is used for state management.

It manages application data such as:

* Cow information
* Device information
* Farm boundary
* Livestock statistics
* Alert states
* Loading states

This allows the UI to automatically update when application data changes.

---

## Firebase Realtime Database

**Firebase Realtime Database** is used for real-time livestock data synchronization.

The application receives information such as:

* Cow locations
* Cow information
* Device status
* Battery levels
* Boundary data
* Livestock monitoring information

Firebase allows the Flutter application to access the latest data from the CowGuard backend.

---

## Firebase Authentication

**Firebase Authentication** can be used to provide secure user authentication for the mobile application.

It allows authorized users to access the CowGuard monitoring system.

---

## Maps

A map component is used to visualize:

* Cow GPS locations
* Farm boundaries
* Livestock movement
* Geofence information

The map provides an interactive interface for real-time livestock tracking.

---

## Material Design

Flutter's **Material Design** components are used to create the mobile interface.

The application uses:

* Cards
* Buttons
* Icons
* Navigation
* Dialogs
* Progress indicators
* Status indicators
* Responsive layouts

---

# 🎯 Main Objective

The main objective of the CowGuard mobile application is to provide farmers with **real-time mobile access to their livestock monitoring system**.

Instead of depending only on a desktop or web dashboard, farmers can use an Android device to:

* Monitor cattle
* Track livestock locations
* Check farm boundaries
* Detect escaped cattle
* Monitor tracking devices
* Check battery levels
* View alerts
* Access real-time farm information

---

# 🚀 Project Status

**Status:** Active Development 🚧

The CowGuard Flutter application is being developed as the mobile application component of the complete **CowGuard Smart Livestock Monitoring System**.

The application is designed to work together with the existing CowGuard IoT, backend, Firebase, and web dashboard components.

---

## 🐄 CowGuard

### Smart Livestock Monitoring System

**Monitor • Track • Protect**

Built using:

**Flutter • Dart • Firebase • Provider • ESP32 • GPS • LoRa • MQTT • HiveMQ • Node.js**
