#include <stdio.h>
int main()
{
	short n;
	printf("Nhap so nguyen (1~7): ");
	scanf("%hi",&n);
	switch (n)
	{
		case 1: printf("Thu hai"); break;
		case 2: printf("Thu ba"); break;
		case 3: printf("Thu tu"); break;
		case 4: printf("Thu nam"); break;
		case 5: printf("Thu sau"); break;
		case 6: printf("Thu bay"); break;
		case 7: printf("Chu nhat"); break;
		default: printf("So da nhap khong hop le");
	}
}

