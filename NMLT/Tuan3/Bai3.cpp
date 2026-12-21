#include <stdio.h>

main()
{
	float x,a,b;
	printf("Phuong trinh ax+b = 0\n");
	printf("Nhap so a: ");
	scanf("%f",&a);
	printf("Nhap so b: ");
	scanf("%f",&b);
	if (a!=0)
		{
			x = -b/a;
			printf("Nghiem phuong trinh la: y = %.2f.",x);
		}
	else if (b == 0)
		printf("Phuong trinh co vo so nghiem.");
		else
			printf("Phuong trinh vo nghiem.");
}
