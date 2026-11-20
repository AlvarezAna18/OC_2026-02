%macro PROTOENTRADA 0
    push ebp
    mov ebp, esp
%endmacro

%macro PROTOSALIDA 0
    mov esp, ebp
    pop ebp
%endmacro

%macro BIT 1
	push ecx

	mov cl, byte[ebp+12] ;para mover bit a bit
	and cl, 7
	%1 al, cl ;ver si es get o set

	pop ecx
%endmacro

section .text
global _setbit
global _getbit

;activar el bit---------------------------------------
_setbit:
    PROTOENTRADA
    push ebx
    
	mov ebx, dword[ebp+8]
    ;inicio de arreglo
	mov al, 1

    BIT shl ;mover a derecha
	or byte[ebx], al 
    ;activa el bit
    
	pop ebx
	PROTOSALIDA
ret


;consulta bit---------------------------------------
_getbit:
 PROTOENTRADA
        xor eax, eax 
        ;valor de retorno
		mov al, byte[ebp+8] 
        ;direccion
 
		BIT shr ;mover a derecha
		and al, 1  ;para saber si es 1 o 0
PROTOSALIDA
ret