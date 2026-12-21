#include <stdio.h>

int giaiThua(int n);

int main()
{
	int n,kq;
	do
	{
		printf("Nhap n: ");
		scanf("%d",&n);	
	}
	while (n < 0);
	kq = giaiThua(n);
	printf("P = %d", kq);
}

int giaiThua(int N)
{
	int i, tich = 1;
	for (i = 1; i <= N; i++)
	tich *= i;
	return tich;
}

