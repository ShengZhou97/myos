; 第 1 课：没有操作系统，只有这 512 字节。
;
; BIOS 把磁盘的前 512 字节读到内存 0x7C00，然后跳过来执行。
; 作用类似 STM32 的 Reset_Handler：这是我们的第一条指令。

bits 16                 ; CPU 刚启动时处于 16 位模式
org 0x7C00              ; 告诉汇编器：这段代码会被放在 0x7C00

start:
    xor ax, ax          ; ax = 0（自己和自己异或）
    mov ds, ax          ; 数据段从 0 开始
    mov ss, ax          ; 栈段从 0 开始
    mov sp, 0x7C00      ; 栈顶放在代码下面，向低地址增长
    cld                 ; 让 lodsb 每次向后移动

    mov si, message     ; si 指向字符串，相当于 C 的 char *p = message

print:
    lodsb               ; al = *p++
    test al, al         ; 读到结尾的 0 了吗？
    jz halt             ; 是，结束
    mov ah, 0x0E        ; BIOS 功能号：在屏幕上显示一个字符
    mov bx, 0x0007      ; 第 0 页，浅灰色
    int 0x10            ; 请 BIOS 执行，像 STM32 的 SVC
    jmp print           ; 继续下一个字符

halt:
    cli                 ; 关中断
.loop:
    hlt                 ; 让 CPU 休眠，像 STM32 的 WFI
    jmp .loop           ; 相当于 while (1);

message:
    db "Hello from my OS!", 13, 10, 0   ; 13、10 是回车换行，0 是结尾

times 510 - ($ - $$) db 0   ; 用 0 填满到第 510 字节
dw 0xAA55                   ; 最后 2 字节是标记，BIOS 靠它认出启动盘
