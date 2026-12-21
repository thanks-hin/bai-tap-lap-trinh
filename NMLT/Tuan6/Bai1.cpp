#include <stdio.h>
int main()
{
	float c,f; int i,j;
	printf("%7s","Celcius");
	printf("%12s","Fahrenheit");
	printf("%20s","Fahrenheit");
	printf("%9s","Celcius");
	printf("\n");
	for (i = 0, j = 32; i <= 10, j <= 42; i++, j++)
	{
		//in c,f 2 cot dau
		printf("%7d",i);
		f = (9*i)/5 + 32;
		printf("%12.2f",f);
		//in f,c 2 cot sau
		printf("%20d",j);
		c = (5*(j - 32))/9;
		printf("%9.2f",c);
		printf("\n");
	}
}

