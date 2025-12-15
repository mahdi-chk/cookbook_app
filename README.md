# 📱 CookBook App – Flutter

## 🧑‍🎓 Projet académique

**Conception et développement d’une application mobile de recherche et de gestion de recettes de cuisine**
Module : **WebSphere (Flutter)** – 5ᵉ année Ingénierie Informatique et Réseaux
Année universitaire : **2025–2026**

---

## 👥 Réalisé par

* **El Mahdi Chakouch**
* **Younes Sadoq**

**Encadré par :** Dr. Abdoul Nasser Hamidou

---

## 🎯 Objectif du projet

Ce projet vise à concevoir une application mobile multiplateforme permettant la **recherche**, la **consultation** et la **gestion intelligente de recettes de cuisine**. L’application offre une expérience utilisateur fluide, moderne et intuitive, tout en respectant les bonnes pratiques du développement Flutter.

---

## 🚀 Fonctionnalités principales

* 🔐 Authentification utilisateur (session persistante)
* 🔍 Recherche de recettes via une API REST (**TheMealDB**)
* 📖 Consultation détaillée des recettes
* ⭐ Gestion des recettes favorites (stockage local)
* 🛒 Liste de courses intelligente générée automatiquement
* ⏱️ Timer de cuisson interactif
* 📶 Mode hors-ligne pour les données sauvegardées

---

## 🧱 Architecture du projet

L’application repose sur une **architecture modulaire et maintenable**, organisée en trois couches principales :

* **Core** : constantes, thèmes, configuration globale
* **Data** : modèles, services API, repositories, base locale Hive
* **Presentation** : écrans, widgets, gestion d’état

### 🔄 Gestion d’état

* **Provider** (Observer Pattern)

### 🧩 Design Patterns utilisés

* Repository Pattern
* Provider / Observer Pattern
* Factory Pattern (parsing JSON)

---

## 🛠️ Technologies & outils

* **Flutter & Dart**
* **Provider** – gestion d’état
* **Hive** – base de données locale NoSQL
* **Dio** – client HTTP (API REST)
* **Material Design 3**
* **VS Code / Android Studio**
* **Git & GitHub**

---

## 📂 Structure du projet

```
lib/
 ├── core/
 ├── data/
 │   ├── models/
 │   ├── repositories/
 │   └── services/
 ├── presentation/
 │   ├── screens/
 │   ├── widgets/
 │   └── providers/
 └── main.dart
```

---

## ▶️ Installation et exécution

1. Cloner le dépôt :

```bash
git clone https://github.com/mahdi-chk/cookbook_app.git
```

2. Accéder au dossier du projet :

```bash
cd cookbook_app
```

3. Installer les dépendances :

```bash
flutter pub get
```

4. Lancer l’application :

```bash
flutter run
```

---

## 📚 Références

* Flutter Documentation – flutter.dev
* Dart Language Guide – dart.dev
* Provider – pub.dev
* Hive Database – hivedb.dev
* Dio HTTP Client – GitHub
* API TheMealDB – themealdb.com

---

## ✅ Conclusion

Ce projet constitue une base solide, évolutive et conforme aux standards académiques et professionnels du développement mobile Flutter. Il met en œuvre une architecture claire, des outils modernes et une expérience utilisateur optimisée.
