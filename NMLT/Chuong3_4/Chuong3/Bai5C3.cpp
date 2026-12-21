#include <stdio.h>
#include <math.h>
int main()
{
	float d,x1,x2,x,a,b,c;
	printf("Giai phuong trinh ax^2 + bx +c = 0\n");
	printf("Nhap vao gia tri a (khac 0): ");
	scanf("%f",&a);
	printf("Nhap vao gia tri b: ");
	scanf("%f",&b);
	printf("Nhap vao gia tri c: ");
	scanf("%f",&c);
	d = pow(b,2) - 4*a*c;
	if (d > 0)
	{
		x1 = (-b + sqrt(d))/(2*a);
		x2 = (-b - sqrt(d))/(2*a);
		printf("Phuong trinh co 2 nghiem phan biet\n");
		printf("X1 = %.2f\nX2 = %.2f",x1,x2);
	}
	else if (d == 0)
	{
		x = -b/(2*a);
		printf("Phuong trinh co nghiem kep X = %.2f",x);
	}
	else if (d < 0) printf("Phuong trinh vo nghiem");
}

