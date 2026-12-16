section .data

    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
    MULTIPLIER equ 3
    
 section .bss
 
    save_byte resq 1
    save_word resq 1
    save_dword resq 1
    save_qword resq 1
    save_first resq 1
    save_second resq 1
    
    add_result resq 1
    sub_result resq 1
    imul_result resq 1
    div_quotient resq 1 
    div_remainder resq 1
    signed_sum resq 1
    
 section .text
        global main
 main:
        mov rbp, rsp; 
        movzx rax, byte [byte_value]
        mov [save_byte], rax
        movzx rbx, word [word_value]
        mov [save_word], rbx
        mov ecx, dword [dword_value]
        mov [save_dword], rcx
        mov rdx, qword [qword_value]
        mov [save_qword], rdx
        mov r8, qword [first_number]
        mov [save_first], r8
        
        mov r9, qword [second_number]
        mov [save_second], r9
        
        mov rax, [first_number]
        add rax, [second_number]
        mov [add_result], rax
        
        mov rax, [first_number]
        sub rax, [second_number]
        mov [sub_result], rax
        
        mov rax, [first_number]
        imul rax, [second_number]
        mov [imul_result], rax
        
        xor rdx, rdx
        mov rax, [first_number]
        mov rcx, [second_number]
        div rcx
        mov [ div_quotient], rax
        mov [div_remainder], rdx
        
        mov rax, [signed_number]
        add rax, [second_number]
        mov [signed_sum], rax
        
        xor rax, rax
        ret
        
 
  