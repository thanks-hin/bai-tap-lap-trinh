#include <stdio.h>
main()
{
	float c,f;
	printf("Nhap so nhiet do F: ");
	scanf("%f",&f);
	c = ((f-32)*5)/9 ;
	printf("So nhiet do C: %.2f",c);
	fflush(stdin);
	printf("\nNhap so nhiet do C: ");
	scanf("%f",&c);
	f = (9*c)/5 + 32;
	printf("So nhiet do F: %.2f",f);
	
}
