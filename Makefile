# === Arduino AVR core path ===
ARDUINO_CORE=/home/taketook/education/lamp/arduino-core/ArduinoCore-avr
CORE_PATH=$(ARDUINO_CORE)/cores/arduino
VARIANT_PATH=$(ARDUINO_CORE)/variants/standard

# === MCU and Board Settings ===
MCU=atmega328p
F_CPU=16000000L
PORT=/dev/ttyUSB0
BAUD=115200

# === Compiler and Tools ===
CXX=avr-g++
CC=avr-gcc
OBJCOPY=avr-objcopy
CXXFLAGS=-std=gnu++11 -Os -Wall -ffunction-sections -fdata-sections \
         -mmcu=$(MCU) -DF_CPU=$(F_CPU) \
         -I$(CORE_PATH) -I$(VARIANT_PATH)
CFLAGS=-Os -Wall -ffunction-sections -fdata-sections \
       -mmcu=$(MCU) -DF_CPU=$(F_CPU) \
       -I$(CORE_PATH) -I$(VARIANT_PATH)
LDFLAGS=-Os -mmcu=$(MCU) -Wl,--gc-sections

# === Input files ===
SRC_DIR=src


# === Output directory ===
BUILD_DIR=build
TARGET=$(BUILD_DIR)/sketch

# === Object files (in build dir) ===
OBJ=$(BUILD_DIR)/main.o \
    $(BUILD_DIR)/main_core.o \
    $(BUILD_DIR)/wiring.o \
    $(BUILD_DIR)/wiring_digital.o \
    $(BUILD_DIR)/wiring_analog.o \
    $(BUILD_DIR)/hooks.o \
	$(BUILD_DIR)/HardwareSerial.o \
    $(BUILD_DIR)/HardwareSerial0.o \
	$(BUILD_DIR)/Print.o \
	$(BUILD_DIR)/Stream.o

# === Build Targets ===

all: $(TARGET).hex

# Ensure build directory exists
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/main.o: $(SRC_DIR)/main.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/main_core.o: $(CORE_PATH)/main.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/wiring.o: $(CORE_PATH)/wiring.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/wiring_digital.o: $(CORE_PATH)/wiring_digital.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/wiring_analog.o: $(CORE_PATH)/wiring_analog.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/hooks.o: $(CORE_PATH)/hooks.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/HardwareSerial.o: $(CORE_PATH)/HardwareSerial.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/HardwareSerial0.o: $(CORE_PATH)/HardwareSerial0.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/Print.o: $(CORE_PATH)/Print.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/Stream.o: $(CORE_PATH)/Stream.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(TARGET).elf: $(OBJ)
	$(CXX) $(LDFLAGS) $^ -o $@

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex -R .eeprom $< $@

upload: $(TARGET).hex
	avrdude -v -patmega328p -carduino -P$(PORT) -b$(BAUD) -D -Uflash:w:$<:i

clean:
	rm -rf $(BUILD_DIR)
