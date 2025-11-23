.386
.model flat, stdcall
option casemap:none

; Include necessary Windows libraries
includelib kernel32.lib
includelib user32.lib

; Define prototypes for Windows API functions
ExitProcess PROTO :DWORD
MessageBoxA PROTO :DWORD, :DWORD, :DWORD, :DWORD
wsprintfA   PROTO C :DWORD, :DWORD, :VARARG

; Define prototype for our external procedure
CountGreater PROTO :PTR DWORD, :DWORD, :DWORD

.data
    ; Array definition (Example: 10, 55, 20, 60, 5)
    myArray     DWORD 10, 55, 20, 60, 5 
    arrayLen    DWORD 5                 ; Size of the array
    kValue      DWORD 30                ; Value k = 30
    
    ; Text formatting variables
    capt        db "Result Task 13", 0
    formatStr   db "Elements greater than %d: %d", 0
    buffer      db 128 dup(?)           ; Buffer to store the result string

.code
main PROC
    ; 1. Call the external procedure
    invoke CountGreater, ADDR myArray, arrayLen, kValue
    
    ; Result is now in EAX. We need to convert it to text for MessageBox.
    ; We use wsprintfA to format the string: "Elements greater than 30: [Result]"
    
    invoke wsprintfA, ADDR buffer, ADDR formatStr, kValue, eax
    
    ; 2. Display the result in a MessageBox
    invoke MessageBoxA, 0, ADDR buffer, ADDR capt, 0
    
    ; 3. Exit the program
    invoke ExitProcess, 0
main ENDP

END main