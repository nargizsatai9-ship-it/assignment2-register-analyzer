section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    numbers     dq 10, 20, 30, 40, 50

    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    res_indirect    resq 1
    res_indexed     resq 1
    res_elem1       resq 1
    res_elem2       resq 1
    res_elem4       resq 1

    res_and         resb 1
    res_or          resb 1
    res_xor         resb 1
    res_not         resb 1

section .text
    global main

main:
    mov rbp, rsp; for correct debugging
    ; Загрузка переменных в регистры
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al,  [byte_data]
    mov dx,  [word_data]

    ; RAX / EAX / AX / AH / AL
    mov rax, 0x123456789ABCDEF0
    nop
    mov al, 0x55
    nop
    mov ax, 0x1122
    nop
    mov eax, 0xAABBCCDD        
    nop

    
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; Адресация массива (элемент dq = 8 байт)
    mov rax, [numbers]
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [res_indirect], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [res_indexed], rax

    mov rax, [numbers + 1*8]
    mov [res_elem1], rax
    mov rax, [numbers + 2*8]
    mov [res_elem2], rax
    mov rax, [numbers + 4*8]
    mov [res_elem4], rax

    ; Флаги процессора
    mov rax, 25
    sub rax, 25               
    nop

    mov ax, 3
    sub ax, 5                   
    nop

    mov al, 127
    add al, 1                  
    nop

    
    mov al, [bit_a]
    and al, [bit_b]
    mov [res_and], al

    mov al, [bit_a]
    or  al, [bit_b]
    mov [res_or], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [res_xor], al

    mov al, [bit_a]
    not al                      
    mov [res_not], al

    xor eax, eax
    ret