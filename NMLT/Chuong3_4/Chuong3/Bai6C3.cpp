#include <stdio.h>
int main()
{
	char kt;
	printf("Nhap mot ky tu tu ban phim: ");
	scanf("%c",&kt);
	if (kt >= 65 && kt <= 90)
		printf("Day la chu viet hoa.");
	else if (kt >= 97 && kt <= 122)
		printf("Day la chu viet thuong.");
	else if (kt >= 48 && kt <= 57)
		printf("Day la con so.");
	else
		printf("Day la ky tu dac biet.");
}

