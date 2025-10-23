KERNEL_SRC=kernel.c
KERNEL_BIN=boot/kernel.bin
ISO_DIR=iso
ISO_NAME=braydenos.iso

all: $(ISO_NAME)

$(KERNEL_BIN): $(KERNEL_SRC)
    gcc -ffreestanding -c $(KERNEL_SRC) -o $(KERNEL_BIN)

$(ISO_NAME): $(KERNEL_BIN)
    mkdir -p $(ISO_DIR)/boot/grub
    cp $(KERNEL_BIN) $(ISO_DIR)/boot/kernel.bin
    cp boot/grub/grub.cfg $(ISO_DIR)/boot/grub/grub.cfg
    grub-mkrescue -o $(ISO_NAME) $(ISO_DIR)

clean:
    rm -rf boot $(ISO_DIR) $(ISO_NAME)
