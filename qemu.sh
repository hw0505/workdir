qemu-system-x86_64 \
    -m 2G \
    -smp 2 \
    -kernel /home/hw/linux/arch/x86/boot/bzImage \
    -append "root=/dev/vda rw console=ttyS0 init=/sbin/init rootwait" \
    -drive file=/home/hw/image/bullseye.img,format=raw,if=virtio \
    -net user,host=10.0.2.10,hostfwd=tcp:127.0.0.1:10021-:22 \
    -net nic,model=e1000 \
    -enable-kvm \
    -nographic \
    -pidfile vm.pid \
    2>&1 | tee vm.log
