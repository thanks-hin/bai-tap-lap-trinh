#include <stdio.h>

void nguyenAm(int n);
void tongUoc (int n);
void soChinhPhuong (int n);

int main()
{
	int luachon,n;
	printf("1 - Kiem tra ky tu nguyen am\n");
	printf("2 - Tinh tong cac uoc so cua n\n");
	printf("3 - Kiem tra so chinh phuong\n");
	do
	{
		printf("Nhap lua chon: ");
		scanf("%d",&luachon);	
	}
	while (luachon < 1 || luachon > 3);
	
	printf("Nhap N: ");
	scanf("%d",&n);
	
	switch (luachon)
	{
		case 1: nguyenAm(n); break;
		case 2: tongUoc(n); break;
		case 3: soChinhPhuong(n); break;
	}
}

void nguyenAm(int n)
{
	if (n < 0)
	printf("So %d la so nguyen am",n);
	else printf("So %d khong phai la so nguyen am",n);
}

void tongUoc(int n)
{
	int i,tong = 0;
	for (i = 1; i <= n; i++)
	{
		if (n % i == 0)
			tong += i;
	}
	printf("Tong cac uoc so cua %d: %d",n,tong);
}
#include <math.h>
void soChinhPhuong(int n)
{
	int socan = sqrt(n);
	if (socan*socan == n)
		printf("So %d la so chinh phuong",n);
	else printf("So %d khong phai la so chinh phuong",n);
}
