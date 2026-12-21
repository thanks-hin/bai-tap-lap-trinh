#include <stdio.h>
#include <ctype.h>
main()
{
	//hien thi kt HOA
	char kt;
	printf("Nhap 1 ky tu in thuong: ");
	scanf("%c",&kt);
	printf("Ky tu in hoa: %c",toupper(kt));
	//hien thi kt thuong
	fflush(stdin);
	char KT;
	printf("\nNhap 1 ky tu in hoa: ");
	scanf("%c",&KT);
	printf("Ky tu in thuong: %c",tolower(KT));
}
