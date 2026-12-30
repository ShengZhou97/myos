# make      编译出 boot.img
# make run  编译，并在 QEMU 里启动
# make clean 删除编译结果

boot.img: boot.asm
	nasm -f bin $< -o $@

run: boot.img
	qemu-system-x86_64 -drive format=raw,file=boot.img

clean:
	rm -f boot.img

.PHONY: run clean
