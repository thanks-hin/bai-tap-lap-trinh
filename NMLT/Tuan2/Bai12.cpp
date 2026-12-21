#include <stdio.h>
#include <math.h>
#define pi 3.141593
int main()
{
	float x,y1,y2;
	printf("Nhap vao gia tri x: ");
	scanf("%f",&x);
	y1 = 4 * (x*x + 10*x*sqrt(x) + 3*x + 1);
	y2 = (sin(pi*x*x) + sqrt(x*x + 1)) / (exp(2*x) + cos((pi*x)/4));
	printf("y1: %.2f\ny2: %.2f\n",y1,y2);
}

