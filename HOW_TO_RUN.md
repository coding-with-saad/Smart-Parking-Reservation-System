# SmartPark - Project Run & Setup Guide (Roman Urdu)

Is guide mein bataya gaya hai ke aap is SmartPark Flutter project ko apnay computer par kaise setup aur run kar sakte hain.

---

## 1. Prerequisites (Pehle se kya hona chahiye?)

Project ko run karne ke liye aapke system par darj-zail tools install hone chahiye:
- **Flutter SDK** (v3.14 ya isse upar)
- **Dart SDK**
- **Android Studio** ya **VS Code** (Flutter & Dart plugins ke sath)
- Ek Android Emulator ya USB debugging on kiya hua physical Android phone.

---

## 2. Step-by-Step Instructions to Run the App

### Step 1: Project Folder Kholein
Apne terminal ya command prompt (CMD / PowerShell) ko project ke root folder (`D:/Flutter dev/Project/Practice`) par open karein.

### Step 2: Dependencies Install Karein
Project ki tamam required packages aur dependencies download karne ke liye yeh command chalayein:
```bash
flutter pub get
```

### Step 3: Code Analysis Check Karein (Optional)
Agar aap code check karna chahte hain ke koi error toh nahi hai, toh yeh command run karein:
```bash
flutter analyze
```

### Step 4: App Run Karein (Emulator ya Device par)
Apne emulator ko start karein ya phone connect karein, phir app run karne ke liye yeh command chalayein:
```bash
flutter run -d 080293722H001551 
```

### Step 5: Release APK Build Karein (Phone par direct install karne ke liye)
Agar aap apnay mobile phone par bina laptop ke independent app chalane ke liye release APK banana chahte hain, toh yeh command run karein:
```bash
flutter build apk --release
```
Build complete hone ke baad APK is path par mil jaye gi:
`build/app/outputs/flutter-apk/app-release.apk`
Is APK ko apnay phone mein transfer kar ke install kar lein.

---

## 3. Running Tests

Agar aap project ke automated widget/unit tests run karna chahte hain, toh yeh command chalayein:
```bash
flutter test
```