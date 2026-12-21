#include <stdio.h>
#include <math.h>
#define pi 3.141593
main()
{
	float s, r, v;
	printf("Nhap vao dien tich hinh cau: ");
	scanf("%f",&s);
	r = sqrt(s/(4*pi));
	v = (4*pi*pow(r,3))/3;
	printf("The tich hinh cau la: %.2f",v);
}
