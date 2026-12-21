#include <stdio.h>
#include <math.h>
main()
{
	float x,x1,x2,delta,a,b,c;
	printf("Phuong trinh ax^2 + bx + c = 0\n");
	printf("Nhap so a: ");
	scanf("%f",&a);
	printf("Nhap so b: ");
	scanf("%f",&b);
	printf("Nhap so c: ");
	scanf("%f",&c);
	delta = pow(b,2) - 4*a*c;
	printf("%f",delta);
	if (delta > 0) {
		x1 = (-b + sqrt(delta))/(2*a);
		x2 = (-b - sqrt(delta))/(2*a);
		printf("Phuong trinh co 2 nghiem phan biet\n");
		printf("X1 = %.2f.\nX2 = %.2f.",x1,x2);
	}
	else if (delta == 0)
	{	x = -b/(2*a);
		printf("PT co nghiem kep: x = %.2f",x);
	}
		else if (delta < 0) printf("Phuong trinh vo nghiem.");
}
