ESP_ADDR=netclock
ESP_PORT=8266
ESP_PWD=4quitVojwigig
BOARD=d1_mini

UPLOAD_PORT ?= $(shell ls -1tr /dev/tty*USB* 2>/dev/null | tail -1)
UPLOAD_PORT := $(if $(UPLOAD_PORT),$(UPLOAD_PORT),/dev/ttyS0)
UPLOAD_VERB ?= -v

include $(HOME)/Arduino/makeEspArduino/makeEspArduino.mk

#.DEFAULT_GOAL := ota
.DEFAULT_GOAL := flash
