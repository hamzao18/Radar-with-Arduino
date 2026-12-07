import processing.serial.*;

// Serial communication
Serial myPort;

// Data variables
String data = "";
int angle = 0;
int distance = 0;

// Display settings
int screenWidth = 1200;
int screenHeight = 700;
int radarCenterX, radarCenterY;
int radarRadius;

// Detection settings
int detectionThreshold = 30; // Same as Arduino
boolean objectDetected = false;
color alertColor = color(255, 0, 0);
int alertTimer = 0;

void setup() {
  size(1200, 700);
  
  // Calculate radar center and radius
  radarCenterX = width / 2;
  radarCenterY = height - 50;
  radarRadius = 300;
  
  // Connect to Arduino (change COM port as needed)
  println("Available serial ports:");
  printArray(Serial.list());
  
  try {
    myPort = new Serial(this, "COM4", 9600); // Change to your COM port
    myPort.bufferUntil('.');
    println("Connected to Arduino successfully!");
  } catch (Exception e) {
    println("Error: Could not connect to Arduino");
    println("Please check your COM port and try again");
  }
}

void draw() {
  background(0); // Black background
  
  // Draw radar display
  drawRadarBase();
  drawScanLine();
  drawDetectedObject();
  drawInfo();
  
  // Handle alerts
  if (alertTimer > 0) {
    drawAlert();
    alertTimer--;
  }
}

void serialEvent(Serial myPort) {
  try {
    // Read data from Arduino
    data = myPort.readStringUntil('.');
    
    if (data != null) {
      data = data.trim(); // Remove whitespace
      
      // Parse angle and distance
      String[] values = split(data, ',');
      if (values.length == 2) {
        angle = int(values[0]);
        distance = int(values[1]);
        
        // Check for object detection
        if (distance > 0 && distance <= detectionThreshold) {
          objectDetected = true;
          alertTimer = 20; // Show alert for 20 frames
        } else {
          objectDetected = false;
        }
      }
    }
  } catch (Exception e) {
    println("Error reading serial data");
  }
}

void drawRadarBase() {
  pushMatrix();
  translate(radarCenterX, radarCenterY);
  
  // Draw radar circles
  stroke(0, 255, 0); // Green
  strokeWeight(2);
  noFill();
  
  for (int i = 1; i <= 4; i++) {
    int radius = (radarRadius / 4) * i;
    arc(0, 0, radius * 2, radius * 2, PI, TWO_PI);
  }
  
  // Draw angle lines
  for (int i = 0; i <= 180; i += 30) {
    float x = cos(radians(i)) * radarRadius;
    float y = sin(radians(i)) * radarRadius;
    line(0, 0, -x, -y);
  }
  
  // Draw distance labels
  fill(0, 255, 0);
  textAlign(CENTER);
  textSize(12);
  for (int i = 1; i <= 4; i++) {
    int labelDistance = (detectionThreshold / 4) * i;
    int labelRadius = (radarRadius / 4) * i;
    text(labelDistance + "cm", 0, -labelRadius - 5);
  }
  
  popMatrix();
}

void drawScanLine() {
  pushMatrix();
  translate(radarCenterX, radarCenterY);
  
  // Change color based on detection
  if (objectDetected) {
    stroke(255, 100, 100); // Light red
  } else {
    stroke(0, 255, 0); // Green
  }
  
  strokeWeight(3);
  
  // Draw scanning line
  float x = cos(radians(angle)) * radarRadius;
  float y = sin(radians(angle)) * radarRadius;
  line(0, 0, -x, -y);
  
  popMatrix();
}

void drawDetectedObject() {
  if (distance > 0 && distance <= detectionThreshold) {
    pushMatrix();
    translate(radarCenterX, radarCenterY);
    
    // Calculate object position
    float objectDistance = map(distance, 0, detectionThreshold, 0, radarRadius);
    float x = cos(radians(angle)) * objectDistance;
    float y = sin(radians(angle)) * objectDistance;
    
    // Draw object
    if (objectDetected) {
      stroke(255, 0, 0); // Red
      fill(255, 0, 0, 150);
    } else {
      stroke(0, 255, 0); // Green
      fill(0, 255, 0, 150);
    }
    
    strokeWeight(4);
    ellipse(-x, -y, 15, 15);
    
    // Draw line to object
    line(0, 0, -x, -y);
    
    popMatrix();
  }
}

void drawInfo() {
  // Info panel background
  fill(0, 0, 0, 200);
  stroke(0, 255, 0);
  strokeWeight(2);
  rect(20, 20, 300, 150);
  
  // Info text
  fill(0, 255, 0);
  textAlign(LEFT);
  textSize(16);
  text("RADAR SYSTEM", 30, 45);
  
  textSize(14);
  text("Angle: " + angle + "°", 30, 70);
  text("Distance: " + distance + " cm", 30, 90);
  text("Threshold: " + detectionThreshold + " cm", 30, 110);
  
  // Status
  if (objectDetected) {
    fill(255, 0, 0);
    text("STATUS: OBJECT DETECTED!", 30, 135);
  } else if (distance > detectionThreshold) {
    fill(255, 255, 0);
    text("STATUS: OUT OF RANGE", 30, 135);
  } else {
    fill(0, 255, 0);
    text("STATUS: SCANNING...", 30, 135);
  }
  
  // Bottom info bar
  fill(0, 0, 0);
  rect(0, height - 40, width, 40);
  
  fill(0, 255, 0);
  textAlign(CENTER);
  textSize(18);
  text("HAM Radar", width/2, height - 15);
  
  // Instructions
  textAlign(LEFT);
  textSize(12);
  text("Press 'r' to reset | Press 's' to save screenshot", 20, height - 5);
}

void drawAlert() {
  // Flash screen red when object detected
  fill(255, 0, 0, 30);
  rect(0, 0, width, height);
  
  // Alert message
  fill(255, 255, 255);
  textAlign(CENTER);
  textSize(24);
  text(" OBJECT DETECTED ", width/2, 50);
  
  textSize(18);
  text("Distance: " + distance + " cm", width/2, 80);
  text("Angle: " + angle + "°", width/2, 105);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    // Reset system
    angle = 0;
    distance = 0;
    objectDetected = false;
    alertTimer = 0;
    println("System reset");
  }
  
  if (key == 's' || key == 'S') {
    // Save screenshot
    saveFrame("radar-capture-####.png");
    println("Screenshot saved for the distance");
  }
  
  if (key == 'h' || key == 'H') {
    // Show help
    println("=== RADAR CONTROLS ===");
    println("R - Reset system");
    println("S - Save screenshot");
    println("H - Show help");
    println("======================");
  }
}

// Mouse click to adjust threshold (optional)
void mousePressed() {
  if (mouseX > 20 && mouseX < 320 && mouseY > 20 && mouseY < 170) {
    // Clicked on info panel - show details
    println("Current Status:");
    println("Angle: " + angle + "°");
    println("Distance: " + distance + " cm");
    println("Detection: " + (objectDetected ? "YES" : "NO"));
  }
}
