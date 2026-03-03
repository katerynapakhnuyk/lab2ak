all:
	arm-none-eabi-gcc -mthumb -mcpu=cortex-m4 -g -T lscript.ld start.S lab1.S -o firmware.elf -nostdlib

qemu:
	qemu-system-arm -M netduinoplus2 -cpu cortex-m4 -kernel firmware.elf -S -gdb tcp::1234

