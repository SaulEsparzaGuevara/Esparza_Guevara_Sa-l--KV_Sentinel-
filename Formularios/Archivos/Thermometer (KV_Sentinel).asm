#start=Thermometer.exe#
;--------------------------------------------------------------
; Esparza Guevara Saul - 5A
; Guardar como: Thermometer (KV_Sentinel)
;--------------------------------------------------------------
INCLUDE Biblioteca_5A.txt

.MODEL SMALL
.STACK 200H
.DATA

    idArchivo DW 0
    estadoTermometro DB 0FFh 
    
    dirRaiz    DB 'C:\KV_SENTINEL',0
    dirSaul    DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL',0
    archTermometro DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Estatus_Termometro.txt',0

    pantallaTermometro db 10,13,"   @@@@@@@@@@@@@@%::%@@@@@@@@@@@@@@       ", 201, 35 dup(205), 187
             db 10,13,"   @@@@@@@@@@%#.......:#%@@@@@@@@@@       ", 186, "   Kv_Sentinel.exe                 ", 186
             db 10,13,"   @@@@%###*.:::=%**%=:::.**##%@@@@       ", 186, " >> Latencia Cero. Piedad Nula. << ", 186
             db 10,13,"   *.....-***-:%@%.:%@%:-**+-.....+       ", 200, 35 dup(205), 188
             db 10,13,"   +.=#%+.*@%-:%@%.:%@%::%@*.+%#=.+                                        "
             db 10,13,"   +.=@@+.*@%::%@%.:%@%::%@+.*@@=.+                                        "
             db 10,13,"   +.=@@+.*@@##%%%##%%%##@@*.*@@=.+     [ Escaner Termico - Lab Base ]     "
             db 10,13,"   +.+@@*.*@@%#........#%%@*.*@@+.+                                        "
             db 10,13,"   +.+@@@@%*.--%##**##%--.+%@@@@=.+                                        "
             db 10,13,"   +.+@@@*=*#@%=:.**::=%%##=+@@@+.+                                        "
             db 10,13,"   +.+%@==%@@@#.:#%%:.-%@@@%+=@%+.=                                        "
             db 10,13,"   %=.+@@+=%%@%+:....:*%@%#=+@@+.=%                                        "
             db 10,13,"   @=.+@@@#+.==%#++++#%==:=#@@@*.=@                                        "
             db 10,13,"   @%-.++:*%%%*::::::::*%%%*:++:-%@                                        "
             db 10,13,"   @@=.=+:*@@%%%%%##%%%%%@@*:==:=@@                                        "
             db 10,13,"   @@@*:-#@@%::%@%..%@@::%@@*-:*@@@                                        "
             db 10,13,"   @@@@=..=%%::%@%.:%@%::%%=..=@@@@           [X] Presione Para Salir      "
             db 10,13,"   @@@@@+..:#::%@%..%@@::#:..+@@@@@                                        "
             db 10,13,"   @@@@@@%*:.**%@%.:%@@#*::*%@@@@@@       ", 36 dup(196)
             db 10,13,"   @@@@@@@@%+..==#..%+=..+%@@@@@@@@        (C) 2026 Kv_Sentinel.exe        "
             db 10,13,"   @@@@@@@@@@%*.....:..*%@@@@@@@@@@        Todos los derechos reservados.  "
             db 10,13,"   @@@@@@@@@@@@%#....#%@@@@@@@@@@@@                                        ", "$"
             
    msjTermometroSeguro  db " > Estatus: Normal. Sin Firmas.   $"
    msjTermometroPeligro db " [!] Firma Biologica Detectada!   $"
    txtTermometroSeguro  db '[Kv_Sentinel] Termometro: Estado Normal        ',13,10,'$' 
    txtTermometroPeligro db '[Kv_Sentinel] Termometro: Alerta Detectada     ',13,10,'$' 

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX   
    MOV ES, AX
    
    crear_carpeta dirRaiz
    crear_carpeta dirSaul
    
    ; --- Validar si existe el TXT para no borrar el historial ---
    abrir_archivo archTermometro, 1
    JC hacerCreacionTermo
    MOV idArchivo, AX
    cerrar_archivo idArchivo
    JMP finCreacionTermo
hacerCreacionTermo:
    crear_archivo archTermometro, 0
    mov idArchivo, AX
    cerrar_archivo idArchivo
finCreacionTermo:

    MOV estadoTermometro, 0FFh 
    CALL pintarInterfaz
    imp_sincolor pantallaTermometro

bucleTermometro:
    in AL, 125
    cmp AL, 35
    jg checarPeligroTermo

checarSeguroTermo:
    cmp estadoTermometro, 0
    je esperarTecladoTermo 
    
    mov estadoTermometro, 0
    abrir_archivo archTermometro, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    escribir_archivo idArchivo, 49, txtTermometroSeguro
    cerrar_archivo idArchivo

    cursor 0, 0, 0
    colores 2050, 0Ah
    CALL pintarInterfazRapidaTermo
    cursor 13, 42, 0
    imp_sincolor msjTermometroSeguro
    jmp esperarTecladoTermo

checarPeligroTermo:
    cmp estadoTermometro, 1
    je esperarTecladoTermo 
    
    mov estadoTermometro, 1
    abrir_archivo archTermometro, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    escribir_archivo idArchivo, 49, txtTermometroPeligro
    cerrar_archivo idArchivo

    cursor 0, 0, 0
    colores 2050, 0Ch
    CALL pintarInterfazRapidaTermo
    cursor 13, 42, 0
    imp_sincolor msjTermometroPeligro

esperarTecladoTermo:
    mov ah, 1
    int 16h
    jz bucleTermometro  

    mov ah, 0
    int 16h
    cmp al, 'x'
    je salirDelSistema
    cmp al, 'X'
    je salirDelSistema
    jmp bucleTermometro

salirDelSistema:
    mov AX, 4c00h
    int 21h

pintarInterfazRapidaTermo PROC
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
    cursor 19, 42, 0
    colores 37, 0Bh
    cursor 20, 42, 0
    colores 37, 0Bh
    cursor 21, 42, 0
    colores 37, 0Bh
    cursor 0,0,0
    imp_sincolor pantallaTermometro
    RET
pintarInterfazRapidaTermo ENDP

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