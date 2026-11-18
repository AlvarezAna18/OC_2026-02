%include "../../lib/pc_io.inc"  	; incluir declaraciones de procedimiento externos
								; que se encuentran en la biblioteca libpc_io.a

; macro para entrar a un procedimiento
%macro PROTOENTRADA 0
	push ebp
	mov ebp,esp
%endmacro
;----------------------------------------------------
;macro para salir
%macro PROTOSALIDA 0
	mov esp,ebp
	pop ebp
%endmacro

;----------------------------------------------------
;macro while ciclo para los 3 tipos de cambio
;2 parametros
;% 1 saltoo para ver si hace cambio % 2 operacion mov o add

%macro WHILE 2
; Se repite mientras ESI sea menor que ECX.
%%ciclo:
    cmp esi, ecx 
    ;si i < len
    jl %%cuerpo
    jmp %%fin

%%cuerpo:
   ;obtiene elemento actual del arreglo
    ;cada entero ocupa 4 bytes
    mov edx, dword[ebx+esi*4]

    ;resultado guardado
    mov eax, dword[ebp-4] 

    cmp edx, eax
    ; asignar nuevos valores jl min ,jg max ,jmp suma
    %1 %%cambio

    jmp %%incrementar

%%cambio:
    ;actualiza resultado usando mov o add.
    %2 dword [ebp-4], edx

%%incrementar:
    inc esi
    jmp %%ciclo

%%fin:
%endmacro

;----------------------------------------------------
;cmacro for 
%macro FOR 4
    push ecx
    push edx
    mov ecx,%1
    mov edx,%2
    .%4:
        call %3
    loop .%4
    pop edx
    pop ecx
%endmacro

;----------------------------------------------------
section	.text

    global _minimo  
    global _maximo 
    global _sumatoria 
	

	;----------------------------------------------------
	_minimo:
		PROTOENTRADA
        ; reserva espacio para guardar
		sub esp,4

        ;registros que usaremos
        push ebx
        push ecx
        push edx
        push esi

		mov ebx,dword[ebp+8];arreglo
		mov ecx,dword[ebp+12];len
		mov edx,dword[ebx];arreglo[0]
		mov dword[ebp-4],edx;min

		mov esi,0 ;i

        WHILE jl, mov

        pop esi
        pop edx
        pop ecx
        pop ebx

        ;eax igual a minimo
        mov eax, dword[ebp-4]	
        ;lubera auxiliar
        add esp, 4

    PROTOSALIDA
    ret

   ;---------------------------------------------------- 
    _maximo:
        PROTOENTRADA

        ; reserva espacio para guardar maximo
        sub esp, 4

        ;registros
        push ebx
        push ecx
        push edx
        push esi

        ;direccion del arreglo.
        mov ebx, dword [ebp+8]

        ;cant de elementos
        mov ecx, dword [ebp+12]

        ;primer elemento maximo
        mov edx, dword [ebx]
        mov dword [ebp-4], edx

        ;comienza desde el segundo elemento.
        mov esi, 1

        ;si hay numero mayor cambia
        WHILE jg, mov

        pop esi
        pop edx
        pop ecx
        pop ebx

        ;maximo eax para mandar a c
        mov eax, dword [ebp-4]

        ;liberar espacio reservado.
        add esp, 4

        PROTOSALIDA
    ret

   ;---------------------------------------------------- 
    _sumatoria:
        PROTOENTRADA

        ;reserva espacio para guardar maximo
        sub esp, 4

        ;registros
        push ebx
        push ecx
        push edx
        push esi

        ;direccion del arreglo.
        mov ebx, dword [ebp+8]

        ;cantidad de elementos.
        mov ecx, dword [ebp+12]

        ;inicializa suma en 0
        mov dword [ebp-4], 0

        ;sumatoria inicia primer dato
        mov esi, 0

        ;siempre suma
        WHILE jmp, add

        ;liberar espacio
        pop esi
        pop edx
        pop ecx
        pop ebx

        ;eax para devolver a c
        mov eax, dword [ebp-4]

        ;liberar auxiliar
        add esp, 4

        PROTOSALIDA
    ret

    

