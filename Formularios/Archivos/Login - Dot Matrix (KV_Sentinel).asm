#start=Emulation Kit.exe#
;--------------------------------------------------------------
; Esparza Guevara Saul - 5A
; Guardar como: Login - Dot Matrix (KV_Sentinel)
;--------------------------------------------------------------
INCLUDE Biblioteca_5A.txt

.MODEL SMALL
.STACK 200H
.DATA

    idArchivo DW 0
    dirRaiz    DB 'C:\KV_SENTINEL',0
    dirSaul    DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL',0
    archAcceso DB 'C:\KV_SENTINEL\ESPARZA_GUEVARA_SAUL\Bitacora_Acceso.txt',0

    pantallaAcceso db 10,13,"   @@@@@@@@@@@@@@%::%@@@@@@@@@@@@@@       ", 201, 35 dup(205), 187
             db 10,13,"   @@@@@@@@@@%#.......:#%@@@@@@@@@@       ", 186, "   Kv_Sentinel.exe                 ", 186
             db 10,13,"   @@@@%###*.:::=%**%=:::.**##%@@@@       ", 186, " >> Latencia Cero. Piedad Nula. << ", 186
             db 10,13,"   *.....-***-:%@%.:%@%:-**+-.....+       ", 200, 35 dup(205), 188
             db 10,13,"   +.=#%+.*@%-:%@%.:%@%::%@*.+%#=.+                                        "
             db 10,13,"   +.=@@+.*@%::%@%.:%@%::%@+.*@@=.+                                        "
             db 10,13,"   +.=@@+.*@@##%%%##%%%##@@*.*@@=.+         [ Se Requiere Autenticacion ]  "
             db 10,13,"   +.+@@*.*@@%#........#%%@*.*@@+.+                                        "
             db 10,13,"   +.+@@@@%*.--%##**##%--.+%@@@@=.+           Usuario:    [           ]    "
             db 10,13,"   +.+@@@*=*#@%=:.**::=%%##=+@@@+.+                                        "
             db 10,13,"   +.+%@==%@@@#.:#%%:.-%@@@%+=@%+.=           Contrasena: [           ]    "
             db 10,13,"   %=.+@@+=%%@%+:....:*%@%#=+@@+.=%                                        "
             db 10,13,"   @=.+@@@#+.==%#++++#%==:=#@@@*.=@           > Estatus: Esperando Datos   "
             db 10,13,"   @%-.++:*%%%*::::::::*%%%*:++:-%@           > Encriptando Conexion...    "
             db 10,13,"   @@=.=+:*@@%%%%%##%%%%%@@*:==:=@@                                        "
             db 10,13,"   @@@*:-#@@%::%@%..%@@::%@@*-:*@@@                                        "
             db 10,13,"   @@@@=..=%%::%@%.:%@%::%%=..=@@@@           [ Enter ] Para Validar       "
             db 10,13,"   @@@@@+..:#::%@%..%@@::#:..+@@@@@                                        "
             db 10,13,"   @@@@@@%*:.**%@%.:%@@#*::*%@@@@@@       ", 36 dup(196)
             db 10,13,"   @@@@@@@@%+..==#..%+=..+%@@@@@@@@        (C) 2026 Kv_Sentinel.exe        "
             db 10,13,"   @@@@@@@@@@%*.....:..*%@@@@@@@@@@        Todos los derechos reservados.  "
             db 10,13,"   @@@@@@@@@@@@%#....#%@@@@@@@@@@@@                                        ", "$"
             
    bufferUsuario db 12, 0, 12 dup('$')
    bufferClave   db 12, 0, 12 dup('$')
    msjAccesoConcedido db "  > Estatus: Acceso Concedido  $"
    msjAccesoDenegado  db "  > Estatus: Acceso Denegado   $"
    msjContinuar       db "  [ Presione Enter para Continuar ] $"
    
    txtLogBien db '[Kv_Sentinel] Login: Acceso concedido.         ',13,10,'$' 
    txtLogMal  db '[Kv_Sentinel] Login: Acceso denegado.          ',13,10,'$'  
    
    matrizConcedido db 20h, 40h, 30h, 18h, 06h, 00h, 3Eh, 41h, 41h, 00h, 3Eh, 41h, 3Eh, 00h, 7Fh, 0Ch, 7Fh, 00h, 3Eh, 41h, 41h, 00h, 7Fh, 49h, 49h, 00h, 7Fh, 41h, 3Eh, 00h, 7Fh, 00h, 7Fh, 41h, 3Eh, 00h, 3Eh, 41h, 3Eh, 00h
    matrizDenegado  db 63h, 1Ch, 63h, 00h, 00h, 00h, 00h, 00h, 7Fh, 41h, 3Eh, 00h, 7Fh, 49h, 49h, 00h, 7Fh, 0Ch, 7Fh, 00h, 7Fh, 49h, 49h, 00h, 3Eh, 41h, 79h, 00h, 7Fh, 09h, 7Fh, 00h, 7Fh, 41h, 3Eh, 00h, 3Eh, 41h, 3Eh, 00h

.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX   
    MOV ES, AX
    
    crear_carpeta dirRaiz
    crear_carpeta dirSaul
    
    ; --- Validar si existe el TXT para no borrar el historial ---
    abrir_archivo archAcceso, 1
    JC hacerCreacionAcceso
    MOV idArchivo, AX
    cerrar_archivo idArchivo
    JMP finCreacionAcceso
hacerCreacionAcceso:
    crear_archivo archAcceso, 0
    mov idArchivo, AX
    cerrar_archivo idArchivo
finCreacionAcceso:

pantallaDeAcceso:
    CALL pintarInterfaz
    imp_sincolor pantallaAcceso

    cursor 9, 59, 0
    lectura_cadena bufferUsuario
    cursor 11, 59, 0
    lectura_cadena bufferClave

    cmp bufferUsuario[2], 'K'
    jne accesoDenegado
    cmp bufferUsuario[3], 'V'
    jne accesoDenegado
    cmp bufferUsuario[4], '_'
    jne accesoDenegado
    cmp bufferUsuario[5], 'U'
    jne accesoDenegado
    cmp bufferUsuario[6], 'S'
    jne accesoDenegado
    cmp bufferUsuario[7], 'E'
    jne accesoDenegado
    cmp bufferUsuario[8], 'R'
    jne accesoDenegado

    cmp bufferClave[2], '2'
    jne accesoDenegado
    cmp bufferClave[3], '0'
    jne accesoDenegado
    cmp bufferClave[4], '0'
    jne accesoDenegado
    cmp bufferClave[5], '9'
    jne accesoDenegado

    JMP accesoConcedido 

accesoDenegado:
    cursor 13, 44, 0
    imp_sincolor msjAccesoDenegado
    lea SI, matrizDenegado  
    mov DX, 2000h         
    mov CX, 40            
cicloErrorLeds:
    mov AL, [SI]
    out DX, AL
    inc SI
    inc DX
    loop cicloErrorLeds
    
    abrir_archivo archAcceso, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    escribir_archivo idArchivo, 49, txtLogMal
    cerrar_archivo idArchivo
    
    MOV bufferUsuario[2], '$'
    MOV bufferClave[2], '$'
    
    cursor 16, 44, 0
    imp_sincolor msjContinuar
    rastreo
    
    mov DX, 2000h
    mov CX, 40
apagarErrorMatriz:
    mov AL, 0
    out DX, AL
    inc DX
    loop apagarErrorMatriz

    JMP pantallaDeAcceso

accesoConcedido:
    cursor 13, 44, 0
    imp_sincolor msjAccesoConcedido
    lea SI, matrizConcedido 
    mov DX, 2000h         
    mov CX, 40            
cicloExitoLeds:
    mov AL, [SI]
    out DX, AL
    inc SI
    inc DX
    loop cicloExitoLeds

    abrir_archivo archAcceso, 1
    MOV idArchivo, AX
    MOV BX, idArchivo
    XOR CX, CX
    XOR DX, DX
    MOV AH, 42h
    MOV AL, 2
    INT 21h
    escribir_archivo idArchivo, 49, txtLogBien
    cerrar_archivo idArchivo

    cursor 16, 44, 0
    imp_sincolor msjContinuar
    rastreo
    
    mov DX, 2000h
    mov CX, 40
apagarLedsMatriz:
    mov AL, 0
    out DX, AL
    inc DX
    loop apagarLedsMatriz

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