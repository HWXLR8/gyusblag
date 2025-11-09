SKETCH = usblag.ino
FQBN = arduino:avr:uno
PORT = /dev/ttyUSB0
BAUD = 115200

.PHONY: all build upload mon bootstrap boardinfo

all:
	./arduino-cli compile --verbose --upload -p $(PORT) --fqbn $(FQBN) $(SKETCH)

build:
	./arduino-cli compile --verbose --fqbn $(FQBN) $(SKETCH)

upload:
	./arduino-cli upload -p $(PORT) --fqbn $(FQBN) $(SKETCH)

mon:
	./arduino-cli monitor --port $(PORT) --config baudrate=$(BAUD)

bootstrap:
	./arduino-cli core update-index
	./arduino-cli core install arduino:avr
	./arduino-cli lib install "USB Host Shield Library 2.0"

boardinfo:
	./arduino-cli board details --fqbn $(FQBN)

.DEFAULT_GOAL := all
