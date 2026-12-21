#include <stdio.h>
int main()
{
	float a,s = 0; int n;
	printf("Nhap so thuc A: ");
	scanf("%f",&a);
	while (a <= 0)
	{
		printf("Nhap lai (A > 0): ");
		scanf("%f",&a);
	}
	for (n = 1; ; n++)
	{
		s += (float) 1/n;
		if (s > a)
		break;
	}
	printf("N = %d",n);
}

