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
;========Task 2 =========
mov rax, 0x123456789ABCDEF0
mov al, 0x55
mov ax, 0x1122
mov eax, 0xAABBCCDD
;======== Adressing modes =======
mov rax, rbx ;Register addresing
mov rcx, 100 ;Immediate addressing
mov rdx, 0x1234 
mov rax,[numbers] ;Direct memory addressing
mov [direct_result], rax
lea rbx, [numbers] ;Indirect addresing
mov rax, [rbx]
mov [indirect_result], rax
lea rbx, [numbers] ; Based indexed addresing
mov rcx, 2
mov rax, [rbx + rcx * 8] ;Displacement addresing
mov [indexed_result], rax
mov rax, [rbx + 8]
mov [second_result], rax
mov rax, [rbx + 16]
mov [third_result], rax ;third element = 20
mov rcx, 4
mov rax, [rbx + rcx * 8]
mov [fifth_result], rax ;fifth element = 50