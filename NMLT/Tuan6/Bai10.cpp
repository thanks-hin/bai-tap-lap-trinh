#include <stdio.h>
#define G 179
int main()
{
	int i,j,tich;
	for (i = 1; i <= 10; i++)
	{
		for (j = 2; j <= 9; j++)
			{
				tich = i*j;
				printf("%c%dx%2d=%2d",G,j,i,tich);
				if (j == 9)
				printf("%c",G);
			}
		printf("\n");
	}
		
}

