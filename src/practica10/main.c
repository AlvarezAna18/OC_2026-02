#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define SENSORS 2

extern void _setbit(unsigned char*, unsigned char);
extern unsigned char _getbit(unsigned char, unsigned char);

void update_temp(int *temps);
void update_flags(int *temps, int *last_temps, unsigned char *flags);
void print_flag(unsigned char flags);
void mostrar(const char *s);



int main(void)
{
    srand(time(NULL));

    int temps[SENSORS] = {25, 25};
    int last_temps[SENSORS] = {25, 25};
    unsigned char flags[SENSORS] = {1, 1};
    int opcion;

    do
    {
        printf("\n SENSOR 1: ~%d °C ", temps[0]);
        print_flag(flags[0]);

        printf("\n SENSOR 2: ~%d °C ", temps[1]);
        print_flag(flags[1]);

        printf("\n\n1. Actualizar temperaturas");
        printf("\n2. Salir");
        printf("\nOpcion: ");
        scanf("%d", &opcion);

        if(opcion == 1)
        {
            for(int i = 0; i < SENSORS; i++)
                last_temps[i] = temps[i];

            update_temp(temps);
            update_flags(temps, last_temps, flags);
        }

    } while(opcion != 2);

    printf("\nFIN DE PROGRAMA\n");

    return 0;
}

void update_temp(int *temps)
{
    int min = -5;
    int max = 5;

    for(int i = 0; i < SENSORS; i++)
    {
        temps[i] = temps[i] + (rand() % 7) - 3;
    }
}

void update_flags(int *temps, int *last_temps, unsigned char *flags)
{
    for(int i = 0; i < SENSORS; i++)
    {
        int diferencia = temps[i] - last_temps[i];
        int cambio = abs(diferencia);

        flags[i] = 0;

        if(diferencia > 0)
            _setbit(&flags[i], 5);
        else if(diferencia < 0)
            _setbit(&flags[i], 4);
        else
            _setbit(&flags[i], 0);

        if(cambio >= 3)
            _setbit(&flags[i], 3);
        else if(cambio == 2)
            _setbit(&flags[i], 2);
        else if(cambio == 1)
            _setbit(&flags[i], 1);
    }
}

void print_flag(unsigned char flag)
{
    if(_getbit(flag, 0) == 1)
        mostrar("-");

    else if(_getbit(flag, 5) == 1)
    {
        if(_getbit(flag, 3) == 1)
            mostrar(">>>");
        else if(_getbit(flag, 2) == 1)
            mostrar(">>");
        else if(_getbit(flag, 1) == 1)
            mostrar(">");
    }

    else if(_getbit(flag, 4) == 1)
    {
        if(_getbit(flag, 3) == 1)
            mostrar("<<<");
        else if(_getbit(flag, 2) == 1)
            mostrar("<<");
        else if(_getbit(flag, 1) == 1)
            mostrar("<");
    }
}
void mostrar(const char *s)
{
    printf("%s", s);
}