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
