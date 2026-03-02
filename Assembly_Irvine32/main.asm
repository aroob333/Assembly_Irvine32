.386
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD
include Irvine32.inc

.data
str_1      BYTE "HI MY NAME AROB",0
arr_0      DWORD 7,3,9,3,15,5
counter    DWORD 0

.code
main PROC

    ; -----------------------------
    ; Convert string to lowercase
    ; -----------------------------
    mov ecx, LENGTHOF str_1
    mov ebx, OFFSET str_1
    call to_lower

    mov edx, OFFSET str_1
    call WriteString
    call Crlf

    ; -----------------------------
    ; Find value (9) in array
    ; -----------------------------
    mov esi, OFFSET arr_0
    mov ecx, LENGTHOF arr_0
    mov edx, 9
    call find_val
    call WriteHex
    call Crlf

    ; -----------------------------
    ; Count occurrences of 3
    ; -----------------------------
    mov counter, 0
    mov esi, OFFSET arr_0
    mov ecx, LENGTHOF arr_0
    mov edx, 3
    call count
    call WriteDec
    call Crlf

    invoke ExitProcess,0

main ENDP

; =================================
; Convert uppercase A-Z to lowercase
; =================================
to_lower PROC uses ecx ebx eax

L1:
    mov al, [ebx]
    cmp al, 0
    je done_lower

    cmp al, 'A'
    jb skip_lower
    cmp al, 'Z'
    ja skip_lower

    or BYTE PTR [ebx], 00100000b

skip_lower:
    inc ebx
    loop L1

done_lower:
    ret

to_lower ENDP

; =================================
; Find value in array
; Returns address in EAX or 0
; =================================
find_val PROC uses ecx esi eax

L2:
    mov eax, [esi]
    cmp eax, edx
    je found

    add esi, 4
    loop L2

    mov eax, 0
    ret

found:
    mov eax, esi
    ret

find_val ENDP

; =================================
; Count occurrences of value
; Returns count in EAX
; =================================
count PROC uses ecx esi eax

L3:
    cmp [esi], edx
    jne skip_count

    inc counter

skip_count:
    add esi, 4
    loop L3

    mov eax, counter
    ret

count ENDP

END main