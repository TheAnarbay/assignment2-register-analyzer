section .data
value_a dq 100
value_b dq 250
value_c dq 500
byte_data db 0x3A
word_data dw 0x1234

numbers dq 10, 20, 30, 40, 50


bit_a db 0x3C
bit_b db 0x0F

section .bss
mem_indirect resq 1
mem_base_idx resq 1

mem_elem_1 resq 1  
mem_elem_2 resq 1    
mem_elem_4 resq 1 

res_and resb 1
res_or resb 1
res_xor resb 1
res_not resb 1

section .text
global main
main:
    mov rbp, rsp; for correct debugging
    
; 1) REGISTER OPERATIONS AND ORGANIZATION
    ; Task 1:
    mov rax, [value_a] 
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]
    
    ; Task 2:
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD
    
    
; 2) ADDRESSING MODES
    ; Part A:
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234
    
    ; Part B, Task 1, 2:
    mov rax, [numbers]
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [mem_indirect], rax
    
    ; Part B, Task 3:
    mov rbx, numbers
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [mem_base_idx], rax
    
    ; Part B, Task 4:
    lea rbx, [numbers]
    mov rax, [rbx + 8] ; numbers[1]
    mov [mem_elem_1], rax
    
    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8] ; numbers[2]
    mov [mem_elem_2], rax
    
    mov rcx, 3
    mov rax, [rbx + rcx*8 + 8]  ; numbers[4]
    mov [mem_elem_4], rax
    
    xor rax, rax
    
; 3) PROCESSOR FLAGS (RFLAGS)
    ; Part A
    mov rax, 25
    sub rax, 25
    
    ; Part B, C
    mov ax, 3
    sub ax, 5
    
    ; Part D
    mov al, 127
    add al, 1  
    
 ; 4) BITWISE OPERATIONS (8-битный регистр AL)
    ; Part A
    mov al, [bit_a] ; 0x3C = 0011 1100
    and al, [bit_b] ; 0x0F = 0000 1111 -> 0x0C (0000 1100)
    mov [res_and], al
    
    ; Part B
    mov al, [bit_a] ; 0011 1100
    or  al, [bit_b] ; 0000 1111 -> 0x3F (0011 1111)
    mov [res_or], al  
    
    ; Part C
    mov al, [bit_a] ; 0011 1100
    xor al, [bit_b] ; 0000 1111 -> 0x33 (0011 0011)
    mov [res_xor], al

    ; Part D
    mov al, [bit_a] ; 0011 1100
    not al ; -> 0xC3 (1100 0011)
    mov [res_not], al 
    
    
    xor rax, rax
    ret