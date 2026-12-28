 # SmartPark - Project Details & User Guide (Roman Urdu)

Yeh document SmartPark application ke bare mein mukammal tafseelaat faraham karta hai, jisme istemal hone wali technologies, project ka use-case, aur app ko istemal karne ka tarika Roman Urdu mein darj hai.

---

## 1. Technologies Used (Istemal Hone Wali Technologies)

Is project ko banane ke liye darj-zail modern Flutter aur Dart technologies ka istemal kiya gaya hai:

- **Flutter Framework (v3.x+)**: Cross-platform mobile app development ke liye jisse Android aur iOS par barabar performance milti hai.
- **Dart Programming Language**: App ki core business logic, models, aur services ke liye.
- **Provider Package (`provider`)**: State management ke liye taake user session, parking data, aur bookings state ko efficiently manage kiya ja sake.
- **HTTP Package (`http`)**: Backend APIs ke sath communication karne ke liye.
- **Shared Preferences (`shared_preferences`)**: Local storage ke liye taake user profile, bookings history, aur theme preferences offline bhi device par save rahein.
- **Intl Package (`intl`)**: Dates aur time formatting ke liye.
- **Geolocator (`geolocator`)**: Location services aur nearby parking detection ke liye.

---

## 2. Where This Project Might Be Useful (Yeh Project Kahan Istemal Ho Sakta Hai?)

SmartPark ek modern Smart Parking & Reservation System hai jo mukhtalif jagahon par bohot mufeed sabit ho sakta hai:

1. **Commercial Malls & Shopping Centers**: Jahan hazaron gadiyan rozana aati hain aur parking slot ki advance booking ya live availability ki zarurat hoti hai.
2. **Commercial Hubs & Business Districts**: Jaise Islamabad ka Blue Area ya Rawalpindi ka Saddar commercial area, jahan office workers ko parking milna mushkil hota hai.
3. **Airports, Railway Stations & Public Terminals**: Musafiron ke liye advance parking reservation aur vehicle verification ke liye.
4. **Universities & Hospitals**: Students, teachers, aur patients ke liye organized parking management system ke tor par.
5. **Smart City Traffic Management**: Shehron mein traffic congestion ko kam karne aur parking spaces ko efficiently utilize karne ke liye.

---

## 3. How to Use the App (App Ko Kaise Istemal Karein)

SmartPark app ko istemal karne ka tarika buhat asan hai:

### Step 1: Account Creation & Login
- Jab aap app kholte hain, agar account nahi hai toh **Sign Up** par click karein apna Name, Email, Phone Number, aur Password enter kar ke account banayein.
- Agar account pehle se hai toh **Login** karein. (App offline/demo mode mein bhi seamlessly kaam karti hai agar server connect na ho).

### Step 2: Vehicle Type & Location Selection
- Home ya Explore screen par aapko top par **Vehicle Type Selector** milega (Car, Bike, Truck, Rickshaw, Other).
- Apni gadi ka type select karein. App automatically city-based eligibility rules (jaise Islamabad aur Rawalpindi ki restrictions) ke mutabiq sirf wahi parking locations dikhaye gi jo aap ki gadi ke liye eligible hain.

### Step 3: Explore & Select Parking
- Kisi bhi parking location par click karein taake details dekh sakein (Hourly rate, available slots, amenities, address).
- **"Select Parking Slot"** button par click karein.

### Step 4: Slot Selection & Booking Details
- Date aur Start/End Time select karein.
- Apna **Vehicle Registration Number** enter karein (e.g., `ABC-123` ya `LEB-1234`). Note: Vehicle number mein letters aur numbers dono hone lazmi hain.
- Available parking slot choose karein aur **Continue to Confirmation** par jayein.

### Step 5: Booking Confirmation & Real-Time Tracking
- Review screen par details check kar ke **Confirm Booking** dabayein.
- Aapki booking save ho kar **My Bookings** screen mein chale jaye gi:
  - **Upcoming**: Jo booking future time ke liye ki gayi ho.
  - **Active**: Jo booking abhi current time mein chal rahi ho.
  - **Completed**: Jo booking 1 ghanta ya tay shuda waqt guzarne ke baad automatically completed ho jaye.
  - **Cancelled**: Jo booking aap khud cancel karein.
