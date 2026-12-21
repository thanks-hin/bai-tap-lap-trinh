#include <stdio.h>
#include <ctype.h>
main()
{
	char kt;
	printf("Nhap mot chu cai bat ki: ");
	scanf("%c",&kt);
	if (kt == toupper(kt))
		printf("Chu thuong: %c",tolower(kt));
	else
		printf("Chu hoa: %c",toupper(kt));
}
