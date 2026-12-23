section .data
;======== Part A =========
value_a dq 100
value_b dq 250
value_c dq 500
byte_data db 0x3A
word_data dw 0x1234
numbers dq 10,20,30,40,50
bit_a db 0x3C
bit_b db 0x0F
section .bss
direct_result resq 1
indirect_result resq 1
indexed_result resq 1
second_result resq 1
third_result resq 1
fifth_result resq 1
and_result resb 1
or_result  resb 1
xor_result resb 1
not_result resb 1
section .text
global main
main:
;========Task 1 =========
mov rax,[value_a]
mov rbx,[value_b]
mov rcx, [value_c]
mov al, [byte_data]
mov dx, [word_data]