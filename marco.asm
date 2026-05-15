.MODEL small
.STACK 100h

.DATA

.CODE

MAIN PROC

; =========================================
; INICIALIZAR SEGMENTO DE DATOS
; =========================================

MOV AX,@DATA
MOV DS,AX

; =========================================
; ACTIVAR MODO GRAFICO 04H
; 320x200 - 4 colores
; =========================================

MOV AH,00H
MOV AL,04H
INT 10H

; =========================================
; CAMBIAR COLOR DE FONDO
; =========================================

MOV AH,0BH
MOV BH,00H
MOV BL,01H
INT 10H

; =========================================
; DIBUJAR MARCO
; =========================================

; -------------------------
; LINEA SUPERIOR
; -------------------------

MOV CX,10
MOV DX,10

LINEA1:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
CMP CX,310
JNE LINEA1

; -------------------------
; LINEA IZQUIERDA
; -------------------------

MOV CX,10
MOV DX,10

LINEA2:

MOV AH,0CH
MOV AL,03H
INT 10H

INC DX
CMP DX,190
JNE LINEA2

; -------------------------
; LINEA INFERIOR
; -------------------------

MOV CX,10
MOV DX,190

LINEA3:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
CMP CX,310
JNE LINEA3

; -------------------------
; LINEA DERECHA
; -------------------------

MOV CX,310
MOV DX,10

LINEA4:

MOV AH,0CH
MOV AL,03H
INT 10H

INC DX
CMP DX,190
JNE LINEA4

; =========================================
; ESTRELLAS
; =========================================

MOV CX,40
MOV DX,30
CALL ESTRELLA

MOV CX,70
MOV DX,50
CALL ESTRELLA

MOV CX,100
MOV DX,20
CALL ESTRELLA

MOV CX,130
MOV DX,70
CALL ESTRELLA

MOV CX,160
MOV DX,40
CALL ESTRELLA

MOV CX,200
MOV DX,80
CALL ESTRELLA

MOV CX,250
MOV DX,30
CALL ESTRELLA

MOV CX,280
MOV DX,60
CALL ESTRELLA

MOV CX,60
MOV DX,110
CALL ESTRELLA

MOV CX,230
MOV DX,120
CALL ESTRELLA

; =========================================
; ASTEROIDE 20x20
; =========================================

MOV BX,0

ASTEROIDE_Y:

MOV SI,0

ASTEROIDE_X:

MOV CX,140
ADD CX,SI

MOV DX,20
ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC SI
CMP SI,20
JNE ASTEROIDE_X

INC BX
CMP BX,20
JNE ASTEROIDE_Y

; =========================================
; NAVE ESPACIAL
; =========================================

; =========================================
; CABINA CENTRAL
; =========================================

MOV BX,0

CABINA_Y:

MOV SI,0

CABINA_X:

MOV CX,145
ADD CX,SI

MOV DX,120
ADD DX,BX

MOV AH,0CH
MOV AL,03H
INT 10H

INC SI
CMP SI,10
JNE CABINA_X

INC BX
CMP BX,20
JNE CABINA_Y

; =========================================
; PUNTA SUPERIOR
; =========================================

MOV CX,150
MOV DX,100

PUNTA1:

MOV AH,0CH
MOV AL,03H
INT 10H

DEC CX
INC DX

CMP DX,120
JNE PUNTA1

MOV CX,150
MOV DX,100

PUNTA2:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
INC DX

CMP DX,120
JNE PUNTA2

; =========================================
; ALA IZQUIERDA
; =========================================

MOV CX,110
MOV DX,150

ALA1:

MOV AH,0CH
MOV AL,02H
INT 10H

INC CX
DEC DX

CMP CX,150
JNE ALA1

; =========================================
; ALA DERECHA
; =========================================

MOV CX,190
MOV DX,150

ALA2:

MOV AH,0CH
MOV AL,02H
INT 10H

DEC CX
DEC DX

CMP CX,150
JNE ALA2

; =========================================
; BASE DE LA NAVE
; =========================================

MOV CX,120
MOV DX,150

BASE1:

MOV AH,0CH
MOV AL,03H
INT 10H

INC CX
CMP CX,180
JNE BASE1

; =========================================
; MOTOR IZQUIERDO
; =========================================

MOV BX,0

MOTOR1_Y:

MOV SI,0

MOTOR1_X:

MOV CX,132
ADD CX,SI

MOV DX,150
ADD DX,BX

MOV AH,0CH
MOV AL,03H
INT 10H

INC SI
CMP SI,8
JNE MOTOR1_X

INC BX
CMP BX,10
JNE MOTOR1_Y

; =========================================
; MOTOR DERECHO
; =========================================

MOV BX,0

MOTOR2_Y:

MOV SI,0

MOTOR2_X:

MOV CX,160
ADD CX,SI

MOV DX,150
ADD DX,BX

MOV AH,0CH
MOV AL,03H
INT 10H

INC SI
CMP SI,8
JNE MOTOR2_X

INC BX
CMP BX,10
JNE MOTOR2_Y

; =========================================
; FUEGO IZQUIERDO
; =========================================

MOV BX,0

FUEGO1_Y:

MOV SI,0

FUEGO1_X:

MOV CX,133
ADD CX,SI

MOV DX,160
ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC SI
CMP SI,6
JNE FUEGO1_X

INC BX
CMP BX,15
JNE FUEGO1_Y

; =========================================
; FUEGO DERECHO
; =========================================

MOV BX,0

FUEGO2_Y:

MOV SI,0

FUEGO2_X:

MOV CX,161
ADD CX,SI

MOV DX,160
ADD DX,BX

MOV AH,0CH
MOV AL,02H
INT 10H

INC SI
CMP SI,6
JNE FUEGO2_X

INC BX
CMP BX,15
JNE FUEGO2_Y

; =========================================
; ESPERAR TECLA
; =========================================

MOV AH,00H
INT 16H

; =========================================
; REGRESAR A MODO TEXTO
; =========================================

MOV AH,00H
MOV AL,03H
INT 10H

MOV AX,4C00H
INT 21H

MAIN ENDP

; =========================================
; PROCEDIMIENTO ESTRELLA
; =========================================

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