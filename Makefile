TOOLCHAIN = arm-none-eabi
AS        = $(TOOLCHAIN)-as
CC        = $(TOOLCHAIN)-gcc
LD        = $(TOOLCHAIN)-gcc        # ← use gcc as linker, not ld
OBJCOPY   = $(TOOLCHAIN)-objcopy
OBJDUMP   = $(TOOLCHAIN)-objdump

ASFLAGS   = -mcpu=cortex-m4 -mthumb -mthumb-interwork -g
CFLAGS    = -mcpu=cortex-m4 -mthumb -mthumb-interwork -g \
            -fno-builtin -nostdlib -nostartfiles \
            -Wall -O1

TARGET    = main
LDFLAGS   = -T linker.ld -nostdlib -nostartfiles

ASM_SRCS  := $(wildcard src/*.s)
C_SRCS    := $(wildcard src/*.c)

ASM_OBJS  := $(ASM_SRCS:src/%.s=build/%.o)
C_OBJS    := $(C_SRCS:src/%.c=build/%.o)
ALL_OBJS  := $(ASM_OBJS) $(C_OBJS)

.PHONY: all flash disasm clean

all: $(TARGET).hex

build:
	mkdir -p build

build/%.o: src/%.s | build
	$(AS) $(ASFLAGS) $< -o $@

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf: $(ALL_OBJS) linker.ld
	$(LD) $(LDFLAGS) $(ALL_OBJS) -o $@

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex $< $@

flash: $(TARGET).hex
	@echo "Mounting MICROBIT..."
	@udisksctl mount -b $$(readlink -f /dev/disk/by-label/MICROBIT) || true
	@MICROBIT_PATH=$$(findmnt -no TARGET LABEL=MICROBIT); \
	 echo "MICROBIT path = $$MICROBIT_PATH"; \
	 cp $(TARGET).hex $$MICROBIT_PATH

disasm: $(TARGET).elf
	$(OBJDUMP) -d $

clean:
	rm -rf build *.elf *.hex
