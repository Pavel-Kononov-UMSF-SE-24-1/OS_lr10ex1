.386
.model flat, stdcall
option casemap:none

.code

; Procedure: CountGreater
; Arguments:
;   arrPtr (DWORD) - pointer to the array
;   arrSize (DWORD) - number of elements in the array
;   kVal (DWORD) - value k to compare against
; Returns:
;   EAX - count of elements greater than k

CountGreater PROC uses ebx esi, arrPtr:PTR DWORD, arrSize:DWORD, kVal:DWORD
    
    mov esi, arrPtr         ; Load address of the array into ESI register
    mov ecx, arrSize        ; Load loop counter (number of elements)
    xor eax, eax            ; Initialize result counter (EAX = 0)

    cmp ecx, 0              ; Check if array size is 0
    je Done                 ; If size is 0, jump to end

ScanLoop:
    mov ebx, [esi]          ; Load current array element into EBX
    
    cmp ebx, kVal           ; Compare array element with k
    jle NotGreater          ; If element <= k, jump to NotGreater label (skip increment)
    
    inc eax                 ; If element > k, increment the counter

NotGreater:
    add esi, 4              ; Move pointer to the next element (DWORD is 4 bytes)
    dec ecx                 ; Decrement loop counter
    jnz ScanLoop            ; If ecx != 0, repeat the loop

Done:
    ret
CountGreater ENDP

END