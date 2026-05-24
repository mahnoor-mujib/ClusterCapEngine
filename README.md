# ⚡ ClusterCap Engine

An adaptive, hardware-benchmarked application cluster generator built using Flutter. The system dynamically profiles the host device's processing boundaries to safely orchestrate, spawn, and simulate multiple synchronized micro-app nodes simultaneously without performance degradation.

---

## 🚀 Key Features

* **AI Hardware Benchmarking:** Automatically detects the host device's CPU thread/core concurrency at runtime to calculate a safe processing ceiling.
* **Smart Range Selector:** Replaces risky text inputs with a dynamic dropdown menu that safe-locks configuration limits (from 1 up to 24 application instances).
* **Multi-Instance Orchestration:** Spawns a parallel matrix of responsive micro-apps, mapping unique contextual content, custom-sequenced themes, and action pools without rendering overlaps.
* **Integrated Workspace Simulator:** Features an interactive live mobile preview layout to test and monitor individual running application instances on the fly.

---

## 🛠️ Project Structure Note

To keep the repository clean and lightweight, only the core logic and configuration assets have been tracked:
* `lib/main.dart` — The entire architecture, state machinery, and UI engine.
* `pubspec.yaml` — Environment setup and package dependencies.
* `generated_plugin_registrant.dart` — Web plugin configuration.

---

## 💻 Setup & Installation Guide

Since the platform-specific build folders are excluded, follow these quick steps to regenerate the environment and run the project locally on your machine:

### 1. Prerequisites
Make sure you have the Flutter SDK installed on your system. Verify your installation by running:
```bash
flutter doctor
