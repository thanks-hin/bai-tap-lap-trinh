#include <stdio.h>
#include <math.h>
int main()
{
	float x;
	printf("Nhap X: ");
	scanf("%f",&x);
	
	//ham tinh giai thua
	int i,n;
	float giaithua = 1;
	for (i = 1; i <= n; i++)
		giaithua *= i;
	return (float) giaithua;
	
	//ham tinh luy thua
	int j,luythua,p;
	for (j = 0; j <= n; j++)
		luythua += i;
}

