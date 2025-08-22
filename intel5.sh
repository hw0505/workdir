QEMU_BIOS_IN_RAM=1 /home/hw/qemu-4.2.0/build/x86_64-softmmu/qemu-system-x86_64 \
    -enable-kvm \
    -machine q35,kernel_irqchip,sata=false,smbus=false \
    -m 1G -smp 1 -cpu host,-la57 \
    -bios /home/hw/workdir/TDVF_sdv_1G.fd \
    -kernel /home/hw/tdx-linux/arch/x86/boot/bzImage \
    -append "earlyprintk=ttyS0 console=ttyS0 init=/sbin/init root=/dev/vda rw nokaslr force_tdx_guest mitigations=off mce=off" \
    -drive id=drive0,file=/home/hw/image/bullseye.img,if=virtio \
    -device virtio-serial \
    -netdev user,id=mynet0,hostfwd=tcp::10322-:22 \
    -device virtio-net-pci,netdev=mynet0 \
    -serial stdio \
    -monitor telnet:127.0.0.1:9091,server,nowait \
    -snapshot \
    -no-reboot -nographic

