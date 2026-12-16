
; Assignment 1

MULTIPLIER    equ 3

section .data
    byte_value    db 0x2A                 ; 1 byte
    word_value    dw 0x1234               ; 2 bytes
    dword_value   dd 0x12345678           ; 4 bytes
    qword_value   dq 0x1122334455667788   ; 8 bytes

    first_number  dq 125
    second_number dq 8
    signed_number dq -37

section .bss
; copies of loaded values
    out_byte      resq 1
    out_word      resq 1
    out_dword     resq 1
    out_qword     resq 1
    out_first     resq 1
    out_second    resq 1

; results
    add_result    resq 1
    sub_result    resq 1
    mul_result    resq 1
    div_quotient  resq 1
    div_remainder resq 1
    signed_result resq 1

section .text
    global main

main:
    mov   rbp, rsp

            ; Part B
    movzx rax, byte [byte_value]          ; upper bits are filled with zeros
    mov   [out_byte], rax

    movzx rbx, word [word_value]
    mov   [out_word], rbx

    mov   eax, [dword_value]              ; writing EAX clears the upper 32 bits of RAX
    mov   [out_dword], rax

    mov   rcx, [qword_value]
    mov   [out_qword], rcx

    mov   rbx, [first_number]
    mov   rcx, [second_number]
    mov   [out_first], rbx
    mov   [out_second], rcx

          ; Part C
    mov   rax, rbx
    add   rax, [second_number]            ; memory operand
    mov   [add_result], rax

    mov   rax, rbx
    sub   rax, rcx                        ; register operand
    mov   [sub_result], rax

    mov   rax, rbx
    imul  rax, rcx
    mov   [mul_result], rax

    mov   rax, rbx
    mov   rdx, 0                          ; RDX must be 0 before DIV
    div   rcx                             ; RAX = quotient, RDX = remainder
    mov   [div_quotient], rax
    mov   [div_remainder], rdx

    ; signed addition
    mov   rax, [signed_number]
    add   rax, rcx                        ; -37 + 8 = -29
    mov   [signed_result], rax

    mov   rax, 0
    ret
