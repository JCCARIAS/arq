.MODEL small
.STACK 100h

.DATA

.CODE

MAIN PROC

; =====================================
; INICIALIZAR DATOS
; =====================================

MOV AX,@DATA
MOV DS,AX

; =====================================
; ACTIVAR MODO GRAFICO 04H
; 320x200
; =====================================

MOV AH,00H
MOV AL,04H
INT 10H

; =====================================
; COLOR DE FONDO
; =====================================

MOV AH,0BH
MOV BH,00H
MOV BL,01H
INT 10H

; =====================================
; MARCO
; =====================================

; LINEA SUPERIOR

MOV CX,10
MOV DX,10

LINEA1:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
CMP CX,310
JNE LINEA1

; LINEA IZQUIERDA

MOV CX,10
MOV DX,10

LINEA2:

MOV AH,0CH
MOV AL,03H
INT 10H

INC DX
CMP DX,190
JNE LINEA2

; LINEA INFERIOR

MOV CX,10
MOV DX,190

LINEA3:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
CMP CX,310
JNE LINEA3

; LINEA DERECHA

MOV CX,310
MOV DX,10

LINEA4:

MOV AH,0CH
MOV AL,03H
INT 10H

INC DX
CMP DX,190
JNE LINEA4

; =====================================
; ESTRELLAS
; =====================================

MOV CX,40
MOV DX,30
CALL ESTRELLA

MOV CX,80
MOV DX,50
CALL ESTRELLA

MOV CX,120
MOV DX,20
CALL ESTRELLA

MOV CX,200
MOV DX,40
CALL ESTRELLA

MOV CX,260
MOV DX,60
CALL ESTRELLA

MOV CX,150
MOV DX,80
CALL ESTRELLA

MOV CX,230
MOV DX,100
CALL ESTRELLA

; =====================================
; ASTEROIDE 20x20
; =====================================

MOV BX,0

AST_Y:

MOV SI,0

AST_X:

MOV CX,140
ADD CX,SI

MOV DX,20
ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC SI
CMP SI,20
JNE AST_X

INC BX
CMP BX,20
JNE AST_Y

; =====================================
; NAVE ESPACIAL 20x20
; =====================================

; =====================================
; PUNTA
; =====================================

MOV CX,150
MOV DX,140

MOV AH,0CH
MOV AL,03H
INT 10H

; =====================================
; CUERPO
; =====================================

MOV BX,0

CUERPO_Y:

MOV SI,0

CUERPO_X:

MOV CX,145
ADD CX,SI

MOV DX,145
ADD DX,BX

MOV AH,0CH
MOV AL,03H
INT 10H

INC SI
CMP SI,10
JNE CUERPO_X

INC BX
CMP BX,10
JNE CUERPO_Y

; =====================================
; ALA IZQUIERDA
; =====================================

MOV CX,140
MOV DX,150

ALA1:

MOV AH,0CH
MOV AL,02H
INT 10H

INC CX
DEC DX

CMP CX,150
JNE ALA1

; =====================================
; ALA DERECHA
; =====================================

MOV CX,160
MOV DX,150

ALA2:

MOV AH,0CH
MOV AL,02H
INT 10H

DEC CX
DEC DX

CMP CX,150
JNE ALA2

; =====================================
; FUEGO IZQUIERDO
; =====================================

MOV BX,0

FUEGO1:

MOV CX,147
MOV DX,155

ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC BX
CMP BX,5
JNE FUEGO1

; =====================================
; FUEGO DERECHO
; =====================================

MOV BX,0

FUEGO2:

MOV CX,153
MOV DX,155

ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC BX
CMP BX,5
JNE FUEGO2

; =====================================
; ESPERAR TECLA
; =====================================

MOV AH,00H
INT 16H

; =====================================
; VOLVER A MODO TEXTO
; =====================================

MOV AH,00H
MOV AL,03H
INT 10H

MOV AX,4C00H
INT 21H

MAIN ENDP

; =====================================
; PROCEDIMIENTO ESTRELLA
; =====================================

ESTRELLA PROC

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
INT 10H

DEC CX
INC DX
INT 10H

INC CX
INT 10H

RET

ESTRELLA ENDP

END MAIN