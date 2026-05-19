;--------------------------------------------------------------
; Esparza Guevara Saul - 5A
; Guardar como: Printer (KV_Sentinel)
;--------------------------------------------------------------
INCLUDE Biblioteca_5A.txt

.MODEL SMALL
.STACK 200H
.DATA

    idArchivo DW 0
    dirRaiz    DB 'C:\KV_SENTINEL',0
    dirSaul    DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL',0
    archImpresora DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Reporte_Impresora.txt',0

    pantallaImpresora db 10,13,"   @@@@@@@@@@@@@@%::%@@@@@@@@@@@@@@       ", 201, 35 dup(205), 187
             db 10,13,"   @@@@@@@@@@%#.......:#%@@@@@@@@@@       ", 186, "   Kv_Sentinel.exe                 ", 186
             db 10,13,"   @@@@%###*.:::=%**%=:::.**##%@@@@       ", 186, " >> Latencia Cero. Piedad Nula. << ", 186
             db 10,13,"   *.....-***-:%@%.:%@%:-**+-.....+       ", 200, 35 dup(205), 188
             db 10,13,"   +.=#%+.*@%-:%@%.:%@%::%@*.+%#=.+                                        "
             db 10,13,"   +.=@@+.*@%::%@%.:%@%::%@+.*@@=.+                                        "
             db 10,13,"   +.=@@+.*@@##%%%##%%%##@@*.*@@=.+        [ Sistema De Impresion Lpt1 ]   "
             db 10,13,"   +.+@@*.*@@%#........#%%@*.*@@+.+                                        "
             db 10,13,"   +.+@@@@%*.--%##**##%--.+%@@@@=.+         Agente C.  : [               ] "
             db 10,13,"   +.+@@@*=*#@%=:.**::=%%##=+@@@+.+         Ubicacion  : [               ] "
             db 10,13,"   +.+%@==%@@@#.:#%%:.-%@@@%+=@%+.=         Amenaza    : [               ] "
             db 10,13,"   %=.+@@+=%%@%+:....:*%@%#=+@@+.=%         Estado Zona: [               ] "
             db 10,13,"   @=.+@@@#+.==%#++++#%==:=#@@@*.=@         Notas      : [               ] "
             db 10,13,"   @%-.++:*%%%*::::::::*%%%*:++:-%@                                        "
             db 10,13,"   @@=.=+:*@@%%%%%##%%%%%@@*:==:=@@                                        "
             db 10,13,"   @@@*:-#@@%::%@%..%@@::%@@*-:*@@@                                        "
             db 10,13,"   @@@@=..=%%::%@%.:%@%::%%=..=@@@@          [ Enter ] Avanzar Campo       "
             db 10,13,"   @@@@@+..:#::%@%..%@@::#:..+@@@@@                                        "
             db 10,13,"   @@@@@@%*:.**%@%.:%@@#*::*%@@@@@@       ", 36 dup(196)
             db 10,13,"   @@@@@@@@%+..==#..%+=..+%@@@@@@@@        (C) 2026 Kv_Sentinel.exe        "
             db 10,13,"   @@@@@@@@@@%*.....:..*%@@@@@@@@@@        Todos los derechos reservados.  "
             db 10,13,"   @@@@@@@@@@@@%#....#%@@@@@@@@@@@@                                        ", "$"
    
    bufImp1 db 16, 0, 16 dup('$')
    bufImp2 db 16, 0, 16 dup('$')
    bufImp3 db 16, 0, 16 dup('$')
    bufImp4 db 16, 0, 16 dup('$')
    bufImp5 db 16, 0, 16 dup('$')
    
    etiqImpTitulo db "=== REPORTE KV_SENTINEL ===", 13, 10, "$"
    etiqImp1      db "Agente  : $"
    etiqImp2      db "Ubicaci : $"
    etiqImp3      db "Amenaza : $"
    etiqImp4      db "Estado  : $"
    etiqImp5      db "Notas   : $"
    saltoLinea    db 13,10,'$'
    msjFinalizado db "  [ IMPRESION FINALIZADA - ENTER PARA SALIR ] $"

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX   
    MOV ES, AX

    crear_carpeta dirRaiz
    crear_carpeta dirSaul
    
    ; --- Validar si existe el TXT para no borrar el historial ---
    abrir_archivo archImpresora, 1
    JC hacerCreacionImp
    MOV idArchivo, AX
    cerrar_archivo idArchivo
    JMP finCreacionImp
hacerCreacionImp:
    crear_archivo archImpresora, 0
    mov idArchivo, AX
    cerrar_archivo idArchivo
finCreacionImp:

moduloImpresora:
    CALL pintarInterfaz
    imp_sincolor pantallaImpresora

    cursor 9, 59, 0
    lectura_cadena bufImp1
    cursor 10, 59, 0
    lectura_cadena bufImp2
    cursor 11, 59, 0
    lectura_cadena bufImp3
    cursor 12, 59, 0
    lectura_cadena bufImp4
    cursor 13, 59, 0
    lectura_cadena bufImp5

    abrir_archivo archImpresora, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    
    escribir_archivo idArchivo, 29, etiqImpTitulo
    
    escribir_archivo idArchivo, 10, etiqImp1
    xor cx, cx
    mov cl, bufImp1[1]
    escribir_archivo idArchivo, cx, bufImp1+2
    escribir_archivo idArchivo, 2, saltoLinea

    escribir_archivo idArchivo, 10, etiqImp2
    xor cx, cx
    mov cl, bufImp2[1]
    escribir_archivo idArchivo, cx, bufImp2+2
    escribir_archivo idArchivo, 2, saltoLinea
    
    escribir_archivo idArchivo, 10, etiqImp3
    xor cx, cx
    mov cl, bufImp3[1]
    escribir_archivo idArchivo, cx, bufImp3+2
    escribir_archivo idArchivo, 2, saltoLinea
    
    escribir_archivo idArchivo, 10, etiqImp4
    xor cx, cx
    mov cl, bufImp4[1]
    escribir_archivo idArchivo, cx, bufImp4+2
    escribir_archivo idArchivo, 2, saltoLinea
    
    escribir_archivo idArchivo, 10, etiqImp5
    xor cx, cx
    mov cl, bufImp5[1]
    escribir_archivo idArchivo, cx, bufImp5+2
    escribir_archivo idArchivo, 2, saltoLinea
    escribir_archivo idArchivo, 2, saltoLinea
    
    cerrar_archivo idArchivo

    lea dx, etiqImpTitulo
    call escribePrinter
    lea dx, etiqImp1
    lea si, bufImp1+2
    call mandarParPrinter
    lea dx, etiqImp2
    lea si, bufImp2+2
    call mandarParPrinter
    lea dx, etiqImp3
    lea si, bufImp3+2
    call mandarParPrinter
    lea dx, etiqImp4
    lea si, bufImp4+2
    call mandarParPrinter
    lea dx, etiqImp5
    lea si, bufImp5+2
    call mandarParPrinter
    
    mov dl, 13
    mov ah, 5
    int 21h
    mov dl, 10
    int 21h

    cursor 16, 42, 0
    colores 37, 0Eh
    cursor 16, 42, 0
    imp_sincolor msjFinalizado
    rastreo
    JMP salirDelSistema

escribePrinter PROC
    mov di, dx
lEp:
    mov dl, [di]
    cmp dl, '$'
    je finEp
    mov ah, 5
    int 21h
    inc di
    jmp lEp
finEp:
    ret
escribePrinter ENDP

mandarParPrinter PROC
    call escribePrinter
lMp:
    mov dl, [si]
    cmp dl, '$'
    je finMp
    cmp dl, 13
    je finMp
    mov ah, 5
    int 21h
    inc si
    jmp lMp
finMp:
    mov dl, 13
    mov ah, 5
    int 21h
    mov dl, 10
    int 21h
    ret
mandarParPrinter ENDP

salirDelSistema:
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