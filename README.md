# 26DOS-V0.02
This is 26DOS V 0.02 an OS that's basically kinda like MSDOS. but with upgrades!

the commands to compile and run are these

nasm -f bin main.asm -o 26dos.img

qemu-system-i386 -drive format=raw,file=26dos.img
