#include <stdio.h>
#include <math.h>

int prime (int n);
void printMinMaxDigits (int n);

int main()
{
	int choice, n;
	printf("1 - So nguyen to\n");
	printf("2 - In chu so min, max\n");
	printf("3 - Thoat\n");
	do
	{
		printf("Chon chuc nang: ");
		scanf("%d",&choice);
	}
	while (choice < 1 || choice > 3);
	
	if (choice == 3)
	return 0;
	
	switch(choice)
	{
		case 1: {
			do
			{
				printf("Nhap N: ");
				scanf("%d",&n);
			}
			while (n < 0);
			if (prime(n) == 1)
			printf("%d la so nguyen to",n);
			else printf("%d khong phai la so nguyen to",n);
			break;
		}
		case 2: {
			do
			{
				printf("Nhap N: ");
				scanf("%d",&n);
			}
			while (n < 0);
			printMinMaxDigits(n);
			break;
		}
	}
}

int prime (int n)
{
	int dem = 0,i;
	for (i = 1; i <= sqrt(n); i++)
	{
		if (n % i == 0) {
			dem++;
			if (i != n/i)
				dem++;
		}
	}
	if (dem == 2){
		return 1;
	}
	return 0;
}

void printMinMaxDigits (int n)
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
