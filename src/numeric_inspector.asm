default rel

MULTIPLIER equ 3

section .data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37

section .bss
    saved_byte      resq 1
    saved_word      resq 1
    saved_dword     resq 1
    saved_qword     resq 1
    saved_first     resq 1
    saved_second    resq 1

    res_add         resq 1
    res_sub         resq 1
    res_mul         resq 1
    res_quot        resq 1
    res_rem         resq 1
    res_signed      resq 1

section .text
    global main

main:
    ; load variables into registers
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    mov   edx, dword [dword_value]
    mov   r8,  qword [qword_value]
    mov   r9,  qword [first_number]
    mov   r10, qword [second_number]

    ; store register values in .bss
    mov [saved_byte],   rax
    mov [saved_word],   rcx
    mov [saved_dword],  rdx
    mov [saved_qword],  r8
    mov [saved_first],  r9
    mov [saved_second], r10
    ; addition: 125 + 8 = 133
    mov rax, [first_number]
    add rax, [second_number]
    mov [res_add], rax

    ; subtraction: 125 - 8 = 117
    mov rax, [first_number]
    sub rax, [second_number]
    mov [res_sub], rax
    
    ; multiplication: 125 * 8 = 1000
    mov  rax, [first_number]
    imul rax, [second_number]
    mov  [res_mul], rax
    
    ; unsigned division: 125 / 8 -> 15, rem 5
    xor rdx, rdx
    mov rax, [first_number]
    mov rcx, [second_number]
    div rcx
    mov [res_quot], rax
    mov [res_rem],  rdx

    ; signed addition: -37 + 8 = -29
    mov rax, [signed_number]
    add rax, [second_number]
    mov [res_signed], rax
    xor rax, rax
    ret