#include <stdio.h>

long tong(int n);
long tich(int n);
double luythua(float a, int n);

int main()
{
	int n; float a;
	
		printf("Nhap n: ");
		scanf("%d",&n);
	while (n < 0) {
		printf("Du lieu khong hop le. Nhap lai gia tri n: ");
		scanf("%d",&n);
	}
	printf("Nhap a: ");
	scanf("%f",&a);
	
	printf("S(%d) = %ld\n",n,tong(n));
	printf("P(%d) = %ld\n",n,tich(n));
	printf("A(%d,%.f) = %.lf\n",n,a,luythua(a,n));
}

long tong(int n) {

	if (n == 0) return 0;
	return tong(n-1) + n;
}

long tich(int n) {
	if (n == 1) return 1;
	return tich(n - 1) * n;
}

double luythua(float a, int n) {
	if (n == 0) return 1;
	
	return luythua(a,n - 1) * a;
}
