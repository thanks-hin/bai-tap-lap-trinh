#include <stdio.h>

void printMinMaxDigit (int n);

int main(){
	int n,m;
	printf("Nhap n: ");
	scanf("%d",&n);
	printMinMaxDigit(n);
}

void printMinMaxDigit (int n)
{
	int digit;
	int min, max;
	int sodu = n % 10;
	n= n / 10;
	min = max = sodu;
	while (n>0)
	{
	sodu = n % 10;
	n = n / 10;
	if (min > sodu)
	min = sodu;
	if (max < sodu)
	max = sodu;
	}
	printf("Min = %d",min);
	printf("\nMax = %d",max);
}

