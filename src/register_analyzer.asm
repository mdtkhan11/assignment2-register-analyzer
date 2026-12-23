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
or_result resb 1
xor_result resb 1
not_result resb 1
section .text
global main
main:
    mov rbp, rsp; for correct debugging
;======== Task 1: Register Assignment ========
mov rbp,rsp
mov rax,[value_a]
mov rbx,[value_b]
mov rcx,[value_c]
mov al,[byte_data]
mov dx,[word_data]
;======== Task 2: Register Relationships ========
; RAX, EAX, AX, AH, AL
mov rax,0x123456789ABCDEF0
mov al,0x55
mov ax,0x1122
mov eax,0xAABBCCDD
; RBX, EBX, BX, BH, BL
mov rbx,0x123456789ABCDEF0
mov bl,0x55
mov bh,0xAA
mov bx,0x1122
mov ebx,0xAABBCCDD
; RCX, ECX, CX, CH, CL
mov rcx,0x123456789ABCDEF0
mov cl,0x55
mov ch,0xAA
mov cx,0x1122
mov ecx,0xAABBCCDD
; RDX, EDX, DX, DH, DL
mov rdx,0x123456789ABCDEF0
mov dl,0x55
mov dh,0xAA
mov dx,0x1122
mov edx,0xAABBCCDD
;======== Part 2: Addressing Modes ========
; Register addressing
mov rax,rbx
; Immediate addressing
mov rcx,100
mov rdx,0x1234
; Direct memory addressing
mov rax,[numbers]
mov [direct_result],rax
; Register indirect addressing
lea rbx,[numbers]
mov rax,[rbx]
mov [indirect_result],rax
; Based-indexed addressing
mov rcx,2
mov rax,[rbx+rcx*8]
mov [indexed_result],rax
; Displacement addressing
mov rax,[rbx+8]
mov [second_result],rax
mov rax,[rbx+16]
mov [third_result],rax
; Based-indexed addressing with displacement
mov rcx,3
mov rax,[rbx+rcx*8+8]
mov [fifth_result],rax
;======== Part 3: Processor Flags ========
; Zero Flag
mov rax,25
sub rax,25
; Carry Flag and Sign Flag
mov ax,3
sub ax,5
; Overflow Flag
mov al,127
add al,1
;======== Part 4: Bitwise Operations ========
; AND
mov al,[bit_a]
and al,[bit_b]
mov [and_result],al
; OR
mov al,[bit_a]
or al,[bit_b]
mov [or_result],al
; XOR
mov al,[bit_a]
xor al,[bit_b]
mov [xor_result],al
; NOT
mov al,[bit_a]
not al
mov [not_result],al
;======== Exit Program ========
xor eax,eax
ret