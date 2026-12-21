#include <stdio.h>
#include <math.h>
double tinhEMuX(double x, int n);
int giaiThua(int i);
int main()
{
	int n; float x;
	printf("Nhap so nguyen N > 1 va so thuc x: ");
	scanf("%d %f",&n,&x);
	while (n <= 1)
	{
		printf("Nhap lai N: ");
		scanf("%d",&n);
	}
	printf("e^x ~ %.6lf",tinhEMuX(x,n));
}


double tinhEMuX(double x, int n)
{
	int i;
	double s = 0;
	for (i == 0; i <= n; i++)
	{
		s += pow(x,i)/giaiThua(i);
	}
	return s;
}


int giaiThua (int i)
{
	int j,sum;
	for (j == 1; j <= i; j++)
	{
		sum += j;
	}
	return sum;
}
