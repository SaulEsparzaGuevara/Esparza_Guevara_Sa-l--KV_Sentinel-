#start=Emulation Kit.exe#
;--------------------------------------------------------------
; Esparza Guevara Saul - 5A
; Guardar como: LCD Display (KV_Sentinel)
;--------------------------------------------------------------
INCLUDE Biblioteca_5A.txt

.MODEL SMALL
.STACK 200H
.DATA

    idArchivo DW 0
    dirRaiz    DB 'C:\KV_SENTINEL',0
    dirSaul    DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL',0
    archLcd    DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Estatus_LCD.txt',0

    pantallaLcd db 10,13,"   @@@@@@@@@@@@@@%::%@@@@@@@@@@@@@@       ", 201, 35 dup(205), 187
             db 10,13,"   @@@@@@@@@@%#.......:#%@@@@@@@@@@       ", 186, "   Kv_Sentinel.exe                 ", 186
             db 10,13,"   @@@@%###*.:::=%**%=:::.**##%@@@@       ", 186, " >> Latencia Cero. Piedad Nula. << ", 186
             db 10,13,"   *.....-***-:%@%.:%@%:-**+-.....+       ", 200, 35 dup(205), 188
             db 10,13,"   +.=#%+.*@%-:%@%.:%@%::%@*.+%#=.+                                        "
             db 10,13,"   +.=@@+.*@%::%@%.:%@%::%@+.*@@=.+                                        "
             db 10,13,"   +.=@@+.*@@##%%%##%%%##@@*.*@@=.+         [ Monitor Secundario Lcd ]     "
             db 10,13,"   +.+@@*.*@@%#........#%%@*.*@@+.+                                        "
             db 10,13,"   +.+@@@@%*.--%##**##%--.+%@@@@=.+         Ingrese mensaje a emitir:      "
             db 10,13,"   +.+@@@*=*#@%=:.**::=%%##=+@@@+.+                                        "
             db 10,13,"   +.+%@==%@@@#.:#%%:.-%@@@%+=@%+.=         [                              ]"
             db 10,13,"   %=.+@@+=%%@%+:....:*%@%#=+@@+.=%                                        "
             db 10,13,"   @=.+@@@#+.==%#++++#%==:=#@@@*.=@                                        "
             db 10,13,"   @%-.++:*%%%*::::::::*%%%*:++:-%@                                        "
             db 10,13,"   @@=.=+:*@@%%%%%##%%%%%@@*:==:=@@                                        "
             db 10,13,"   @@@*:-#@@%::%@%..%@@::%@@*-:*@@@                                        "
             db 10,13,"   @@@@=..=%%::%@%.:%@%::%%=..=@@@@          [Enter] Para Transmitir       "
             db 10,13,"   @@@@@+..:#::%@%..%@@::#:..+@@@@@                                        "
             db 10,13,"   @@@@@@%*:.**%@%.:%@@#*::*%@@@@@@       ", 36 dup(196)
             db 10,13,"   @@@@@@@@%+..==#..%+=..+%@@@@@@@@        (C) 2026 Kv_Sentinel.exe        "
             db 10,13,"   @@@@@@@@@@%*.....:..*%@@@@@@@@@@        Todos los derechos reservados.  "
             db 10,13,"   @@@@@@@@@@@@%#....#%@@@@@@@@@@@@                                        ", "$"
    
    bufferLcd    db 31, 0, 31 dup('$')
    txtLcdBitacora db '[Kv_Sentinel] Msg LCD: '
    saltoLinea     db 13,10,'$'

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX   
    MOV ES, AX
    
    crear_carpeta dirRaiz
    crear_carpeta dirSaul
    
    ; --- Validar si existe el TXT para no borrar el historial ---
    abrir_archivo archLcd, 1
    JC hacerCreacionLcd
    MOV idArchivo, AX
    cerrar_archivo idArchivo
    JMP finCreacionLcd
hacerCreacionLcd:
    crear_archivo archLcd, 0
    mov idArchivo, AX
    cerrar_archivo idArchivo
finCreacionLcd:

moduloLcd:
    CALL pintarInterfaz
    imp_sincolor pantallaLcd

    cursor 11, 45, 0 
    lectura_cadena bufferLcd

    abrir_archivo archLcd, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    escribir_archivo idArchivo, 23, txtLcdBitacora
    xor cx, cx
    mov cl, bufferLcd[1]
    escribir_archivo idArchivo, cx, bufferLcd+2
    escribir_archivo idArchivo, 2, saltoLinea
    cerrar_archivo idArchivo

    mov dx, 2040h
    mov cx, 32
    mov al, ' '
limpiarPanelLcd:
    out dx, al
    inc dx
    loop limpiarPanelLcd

    mov dx, 2040h
    xor cx, cx
    mov cl, bufferLcd[1]
    cmp cx, 0
    je finalizarLcd
    lea si, bufferLcd[2]
escribirDatosLcd:
    mov al, [si]
    out dx, al
    inc si
    inc dx
    loop escribirDatosLcd

finalizarLcd:
    rastreo
    mov AX, 4c00h
    int 21h

pintarInterfaz PROC
    cursor 0, 0, 0
    colores 2050, 0Ah 
    cursor 1, 42, 0
    colores 37, 0Bh
    cursor 2, 42, 0
    colores 37, 0Bh
    cursor 3, 42, 0
    colores 37, 0Bh
    cursor 4, 42, 0
    colores 37, 0Bh
    cursor 6, 42, 0
    colores 37, 0Bh
    cursor 7, 42, 0
    colores 37, 0Bh
    cursor 8, 42, 0
    colores 37, 0Bh
    cursor 9, 42, 0
    colores 37, 0Bh
    cursor 10, 42, 0
    colores 37, 0Bh
    cursor 11, 42, 0
    colores 37, 0Bh
    cursor 12, 42, 0
    colores 37, 0Eh
    cursor 13, 42, 0
    colores 37, 0Eh
    cursor 14, 42, 0
    colores 37, 0Eh
    cursor 16, 42, 0
    colores 37, 0Bh
    cursor 17, 42, 0
    colores 37, 0Bh
    cursor 18, 42, 0
    colores 37, 0Bh
    cursor 19, 42, 0
    colores 37, 0Bh
    cursor 20, 42, 0
    colores 37, 0Bh
    cursor 21, 42, 0
    colores 37, 0Bh
    cursor 0, 0, 0
    RET
pintarInterfaz ENDP
END INICIO