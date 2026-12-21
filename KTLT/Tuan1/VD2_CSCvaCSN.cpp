#include <stdio.h>

double capsocong(int n, int a, int r);
double capsonhan(int n, int a, int q);

int main() {
	int n,a,r,q; int dem = 0;
	
	printf("So phan tu n = ");
	scanf("%d",&n);
		
	printf("So hang dau a =  ");
	scanf("%d",&a);
	printf("Cong sai r = ");
	scanf("%d",&r);
	printf("Cong boi q = ");
	scanf("%d",&q);
	if (n <= 0) {
		printf("So n nhap khong hop le. Chuong trinh khong the thuc thi.");
		return 0;
	}
	
	bool xuongDong = true;
	//in 10 csc tren 1 hang
	for (int i = 1; i <= n; i++)
	{
		xuongDong = true;
		printf("%.lf",capsocong(i,a,r));
		dem += 1;
		if (dem < 10) printf("  ");
		if (dem == 10) {
			printf("\n");
			dem = 0;
			xuongDong = false;
		}
	}
	if (xuongDong)
	printf("\n");
	dem = 0;
	
	//in 10 csn tren 1 hang
	for (int j = 1; j <= n; j++)
	{
		printf("%.lf",capsonhan(j,a,q));
		dem += 1;
		if (dem < 10) printf("  ");
		if (dem == 10) {
			printf("\n");
			dem = 0;
		}
	}
}

double capsocong(int n, int a, int r) {
	if (n == 1) return a;
	return capsocong(n - 1,a,r) + r;
}

double capsonhan(int n, int a, int q) {
	if (n == 1) return a;
	return capsonhan(n - 1, a, q) * q;
}
