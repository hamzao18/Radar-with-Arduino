# Arduino Radar System | نظام رادار بالأردوينو 📡

![Arduino](https://img.shields.io/badge/Arduino-00878F?style=flat-square&logo=arduino&logoColor=white)
![Processing](https://img.shields.io/badge/Processing-000000?style=flat-square&logo=processing&logoColor=white)
![C++](https://img.shields.io/badge/C++-00599C?style=flat-square&logo=cplusplus&logoColor=white)

---

## English 🌍

A real-time **180°** radar system that detects objects, measures their distances, and visualizes them on a **Processing** simulation screen with light and sound alerts.

### How It Works ⚙️
A **servo motor** sweeps across **180 degrees** carrying an **ultrasonic sensor** to scan the area ahead:
- The sensor detects objects in front of it and measures their distance.
- When an object enters the detection threshold, a **red** indicator lights up and an alert appears on the radar display along with live angle and distance readings.

### Hardware Used 🛠️
- **Arduino Board:** Controls the components and reads sensor data.
- **Ultrasonic Sensor:** Measures distance and detects objects.
- **Servo Motor:** Sweeps the sensor across 180°.
- **LEDs & Buzzer:** Provide visual (red alert on detection) and audible feedback.
- **Breadboard & Jumper Wires:** Used to wire and connect the circuit.

### Code Responsibilities 💻
- **Arduino Code:** Defines pin mappings and component roles (servo sweeping, ultrasonic distance measurement, red LED & buzzer control, and serial data transmission).
- **Processing Code:** Receives angle and distance data over serial and runs a **radar simulation** showing the sweep, detected target, angle, and distance in real time.

---

## العربية 🇪🇬

نظام رادار بزاوية **180°** يكتشف الأجسام ويقيس مسافاتها لحظياً، ويعرض النتيجة على شاشة محاكاة في **Processing** مع تنبيهات ضوئية وصوتية.

### فكرة المشروع وآلية العمل ⚙️
يتحرك **السيرفو موتور** بزاوية **180 درجة** حاملاً **حساس الألتراسونيك** لمسح المنطقة أمامه. أثناء الدوران:
- يلتقط الحساس أي جسم أمامه ويقيس المسافة بينه وبين الجسم.
- عند اكتشاف جسم ضمن المدى المحدد، ينير مؤشر **أحمر** ويظهر التنبيه على شاشة الرادار مع قراءة الزاوية والمسافة.

### الأدوات المستخدمة 🛠️
- **بوردة أردوينو (Arduino):** للتحكم في المكونات وقراءة البيانات.
- **حساس ألتراسونيك (Ultrasonic Sensor):** لقياس المسافة واكتشاف الأجسام.
- **موتور سيرفو (Servo Motor):** لتحريك الحساس بزاوية 180°.
- **ليدات (LEDs) وبازر (Buzzer):** لإعطاء تنبيه ضوئي (أحمر عند الاكتشاف) وصوتي.
- **بريدو بورد وأسلاك توصيل (Breadboard & Jumper Wires):** لتجميع الدائرة الإلكترونية.

### وظيفة الأكواد 💻
- **كود الأردوينو (Arduino):** يحدد أطراف المكونات ووظيفة كل مكون (تحريك السيرفو، قراءة مسافة الألتراسونيك، تشغيل الليد الأحمر والبازر، وإرسال البيانات عبر السيريال).
- **كود البروسيسينج (Processing):** يستقبل بيانات الزاوية والمسافة ويعمل **محاكاة** بصرية لشاشة رادار تعرض المسح، موقع الجسم، الزاوية، والمسافة لحظياً.

---

## Project Structure | هيكل الملفات 📁

```text
├── arduino/        # Arduino sketch (.ino)
├── processing/     # Processing simulation sketch (.pde)
└── README.md
