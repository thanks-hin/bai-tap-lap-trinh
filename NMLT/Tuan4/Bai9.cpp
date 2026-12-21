#include <stdio.h>
#define ENTER 10
int main()
{
	int kt_so=0, kt_chu=0, kt_khac=0;
	char kt=0;
	printf("Nhap 1 chuoi cac ky tu: ");
	while (kt != ENTER)
	{
		scanf("%c",&kt);
		if (kt >= '0' && kt <= '9')
			kt_so++;
		else if ((kt >= 'a' && kt <= 'z') ||(kt >= 'A' && kt <= 'Z'))
			kt_chu++;
		else kt_khac++;
	}
	printf("So ky tu so: %d",kt_so);
	printf("\nSo ky tu chu: %d",kt_chu);
	printf("\nSo ky tu khac: %d",kt_khac);
}

