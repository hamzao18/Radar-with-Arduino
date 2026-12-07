#include <Servo.h>

// Pin definitions
const int trigPin = 11;        // Ultrasonic trigger pin
const int echoPin = 12;        // Ultrasonic echo pin
const int servoPin = 13;       // Servo motor pin
const int ledPin = 7;          // LED pin
const int ledPin2 = 6;         // Second LED pin
const int buzzerPin = 8;       // Buzzer pin

// Settings
const int detectionRange = 30; // Detection threshold in cm
const int scanDelay = 30;      // Delay between servo steps

// Variables
Servo radar;
int angle = 0;
int distance = 0;
bool scanning = true;

// Function prototypes - ADDED TO FIX COMPILATION ERROR
void scanAndReport();
int measureDistance();
void handleDetection();
void objectDetected();
void noObjectDetected();
void systemStartup();

void setup() {
  // Initialize pins
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
  pinMode(ledPin, OUTPUT);
  pinMode(ledPin2, OUTPUT);
  pinMode(buzzerPin, OUTPUT);
  
  // Start serial communication
  Serial.begin(9600);
  
  // Attach servo
  radar.attach(servoPin);
  
  // Turn off LEDs and buzzer initially
  digitalWrite(ledPin, LOW);
  digitalWrite(ledPin2, LOW);
  digitalWrite(buzzerPin, LOW);
  
  // Startup sequence
  systemStartup();
  
  Serial.println("Radar system ready!");
}

void loop() {
  // Scan from 0 to 180 degrees
  for (angle = 0; angle <= 180; angle++) {
    scanAndReport();
  }
  
  // Scan from 180 to 0 degrees
  for (angle = 180; angle >= 0; angle--) {
    scanAndReport();
  }
}

void scanAndReport() {
  // Move servo to current angle
  radar.write(angle);
  delay(scanDelay);
  
  // Measure distance
  distance = measureDistance();
  
  // Check for objects and trigger alerts
  handleDetection();
  
  // Send data to Processing
  Serial.print(angle);
  Serial.print(",");
  Serial.print(distance);
  Serial.print(".");
}

int measureDistance() {
  // Send ultrasonic pulse
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);
  
  // Read echo time
  long duration = pulseIn(echoPin, HIGH);
  
  // Calculate distance in cm
  int dist = duration * 0.034 / 2;
  
  return dist;
}

void handleDetection() {
  if (distance > 0 && distance <= detectionRange) {
    // Object detected - activate alerts
    objectDetected();
  } else {
    // No object - turn off alerts
    noObjectDetected();
  }
}

void objectDetected() {
  // Turn on both LEDs
  digitalWrite(ledPin, HIGH);
  digitalWrite(ledPin2, HIGH);
  
  // Calculate buzzer frequency based on distance
  // Closer objects = higher frequency (more urgent)
  int frequency = map(distance, 1, detectionRange, 2000, 500);
  
  // Create beeping pattern based on distance
  if (distance <= 10) {
    // Very close - fast beeping
    tone(buzzerPin, frequency, 50);
    delay(20);
    noTone(buzzerPin);
    delay(20);
  } else if (distance <= 20) {
    // Medium distance - medium beeping
    tone(buzzerPin, frequency, 100);
    delay(50);
    noTone(buzzerPin);
    delay(50);
  } else {
    // Far but within range - slow beeping
    tone(buzzerPin, frequency, 150);
    delay(100);
    noTone(buzzerPin);
    delay(100);
  }
}

void noObjectDetected() {
  // Turn off LEDs and buzzer
  digitalWrite(ledPin, LOW);
  digitalWrite(ledPin2, LOW);
  noTone(buzzerPin);
}

void systemStartup() {
  Serial.println("Starting radar system...");
  
  // LED and buzzer startup sequence
  for (int i = 0; i < 3; i++) {
    digitalWrite(ledPin, HIGH);
    digitalWrite(ledPin2, HIGH);
    tone(buzzerPin, 1000, 200);
    delay(300);
    digitalWrite(ledPin, LOW);
    digitalWrite(ledPin2, LOW);
    noTone(buzzerPin);
    delay(200);
  }
  
  // Final startup tone
  digitalWrite(ledPin, HIGH);
  digitalWrite(ledPin2, HIGH);
  tone(buzzerPin, 1500, 500);
  delay(600);
  digitalWrite(ledPin, LOW);
  digitalWrite(ledPin2, LOW);
  noTone(buzzerPin);
  
  // Center the servo
  radar.write(90);
  delay(1000);
  
  Serial.println("System ready - Detection range: " + String(detectionRange) + " cm");
}