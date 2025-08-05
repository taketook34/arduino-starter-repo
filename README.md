## Running Arduino sketches without Arduino IDE (using avr tools)

### Installing mecessary libraries
```
sudo dnf install avr-gcc avr-gcc-c++ avr-libc avrdude make
```
You use own package manager

### Create project
#### Cloning arduino-core library
```
mkdir arduino-core
cd arduino-core
```

Cloning repository (lib to work with arduino)
```
git clone https://github.com/arduino/ArduinoCore-avr.git
```

#### Creating direcotry for source files
Creating directrory with own files
```
mkdir src
touch src/main.cpp
```


### Compiling and uploading
Compile
```
make
```

Upload
```
sudo make upload
```

Clean
```
make clean
```

### Work with serial
If you use Serial
To read data from serial console
```
sudo dnf install minicom
sudo minicom -D /dev/ttyUSB0 -b 115200
```
Warning: You can't flash Arduino when you use minicom
