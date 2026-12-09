const int PULSE_PIN = 35; // Pulse sensor signal wire connected to GPIO35 (ADC1 channel 7)

void setup() {
  Serial.begin(115200); // Start serial communication at 115200 baud
  analogReadResolution(12); // Set ESP32 ADC to 12-bit
}

void loop() {
  int signalValue = analogRead(PULSE_PIN); // Read the current analog voltage from the sensor
  Serial.println(signalValue); // Print the value so the Serial Plotter can graph it
  delay(10); // Small delay, around 100 samples/second, smooth enough to view
}
