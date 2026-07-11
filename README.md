# 🛒 E-Commerce App — Production-Level Flutter Application

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-green)
![State Management](https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-purple)

A fully functional, scalable, and production-ready E-Commerce application built using **Flutter**. This project strongly implements **Clean Architecture** principles to separate concerns into Domain, Data, and Presentation layers, ensuring high maintainability and testability.

---

## 🚀 Project Overview

This application simulates a complete e-commerce experience using [FakeStoreAPI](https://fakestoreapi.com/). It provides users with a seamless shopping experience, from authentication to browsing products and managing their cart.

### ✨ Key Features:
- **Authentication:** Secure Login and Registration system using JWT tokens stored locally via `flutter_secure_storage`.
- **Product Discovery:** Browse all products with stunning staggered animations.
- **Category Filtering:** Dynamically filter products by specific categories.
- **Product Details:** View full details, images, pricing, and ratings of items.
- **Cart Management:** Add items to the cart and view cart summary.
- **Responsive UI:** Pixel-perfect adaptive design for all screen sizes using `flutter_screenutil`.
- **Clean Routing:** Advanced declarative routing and transitions using `go_router`.

---

## 📸 Application Preview

> **[🎬 Click here to watch the App Demo Video!](https://drive.google.com/file/d/1q4YormqnmfP387R7I3lY5kEprQV4VOYy/view?usp=sharing)**

<p align="center">
    <img src="https://drive.google.com/uc?export=view&id=1-jx72Hw7kVq-Qj-n7UM2g2LRlT7UTlXK" height="400" alt="Screenshot 5"/>
    <img src="https://drive.google.com/uc?export=view&id=17uVbqeGtvrt87XOI3xW-jdAZHxLkjXhe" height="400" alt="Screenshot 4"/>
    <img src="https://drive.google.com/uc?export=view&id=1EVYVfMe5yv37tNzG-RpFztU9QhnXMFPX" height="400" alt="Screenshot 3"/>
    <img src="https://drive.google.com/uc?export=view&id=1fRXpkyvVZUjbksHLMPq_DXPmtOv_fH7z" height="400" alt="Screenshot 2"/>
    <img src="https://drive.google.com/uc?export=view&id=1g_jj2tj6opqmfpPIYUm6Tvd2QVpwlH4t" height="400" alt="Screenshot 1"/>
</p>

<p align="center">
  <b>Clean UI • Smooth Animations • Robust Architecture</b>
</p>
---

## 🏗️ Architecture & Design

The project is structured following **Clean Architecture**, divided into feature-based modules. Each feature contains three main layers:

1. **Domain Layer:** The core business logic containing Entities, Repositories (Interfaces), and Use Cases.
2. **Data Layer:** Handles external and internal data. Contains Models, Data Sources (Remote APIs via Dio), and Repository Implementations.
3. **Presentation Layer:** The UI and state management layer, utilizing `Cubit` for state handling and standard Flutter Widgets.

### Dependency Injection
Dependencies are managed cleanly using `get_it` (Service Locator), ensuring modules are loosely coupled and easy to mock.

---

## 🛠 Tech Stack

| Technology | Role |
|------------|------|
| **Flutter** | UI Toolkit |
| **Dart** | Programming Language |
| **Cubit (flutter_bloc)**| State Management |
| **Dio** | HTTP Network Client |
| **GetIt** | Dependency Injection (Service Locator) |
| **GoRouter** | Declarative Navigation & Routing |
| **Dartz** | Functional Programming (Either/Failure Handling) |
| **Flutter ScreenUtil** | UI Responsiveness |
| **Cached Network Image**| Image Caching |

---

## ⚙️ Installation & Setup
Follow these steps to run the project locally:

**1️⃣ Clone the Repository**
```bash
git clone [https://github.com/Moamed1010/E_Commercy_App.git](https://github.com/Moamed1010/E_Commercy_App.git)

2️⃣ Navigate to the Project Directory
Bash
cd E_Commercy_App
3️⃣ Install Dependencies

Bash
flutter pub get
4️⃣ Run the Application

Bash
flutter run
👨‍💻 Developer
Mohamed Nady Mahmoud Abdel Halim
Flutter Developer
Passionate about building scalable, maintainable, and production-ready mobile applications.

<p align="left">
<a href="https://www.google.com/search?q=https://github.com/Moamed1010" target="_blank">
<img src="https://www.google.com/search?q=https://img.shields.io/badge/GitHub-100000%3Fstyle%3Dfor-the-badge%26logo%3Dgithub%26logoColor%3Dwhite" alt="GitHub"/>
</a>
</p>

⭐ If you found this project useful or liked the code structure, please consider giving it a star!
