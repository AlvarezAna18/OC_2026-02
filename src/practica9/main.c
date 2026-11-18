#include <stdio.h>
#define MAX 5

//llamamos las funciones de ensamblador

extern int _minimo(int *arreglo,int len);
extern int _maximo(int *arreglo,int len);
extern int _sumatoria(int *arreglo,int len);


int main(void)
{
    int arreglo[MAX];
	int len;

	printf("Cuantos numeros desea ingresar (1-%d): ", MAX);
    scanf("%d", &len);
    if (len < 1 || len > MAX)
    {
        printf(" no es valido ese tamano\n");
        return 1;
    }
	
    // Capturar los numeros
    for(int i = 0; i < len; i++)
    {
        printf("Ingrese el numero %d: ", i + 1);
        scanf("%d", &arreglo[i]);
    }

    // Mostrar arreglo
	printf("\n Arreglo :");
	for(int i=0; i<len;i++)
	{
		printf("%d	", arreglo[i]);
	}
	printf("\n\r");
    // Llamar a los procedimientos de ensamblador

    printf("\n\r Minimo : %d\n\r",_minimo(arreglo,MAX));
	printf("\n\r Maximo : %d \n\r",_maximo(arreglo,MAX));
    printf("\n\r Sumatoria: %d\n\r",_sumatoria(arreglo,MAX));
	
	return 0;
}


int minimoC(int *arreglo,int len)
{
	int min = arreglo[0];
	for(int i=0; i<len;i++)
	{
		if( arreglo[i] < min)
			min = arreglo[i];
	}
	
	return min;
}