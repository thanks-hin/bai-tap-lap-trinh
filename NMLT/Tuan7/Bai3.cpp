#include <stdio.h>
int tinhtong(int n);

int main()
{
	int n, sum = 0;
	printf("Nhap so n: ");
	scanf("%d",&n);
	if (n >= 0)
	{
		sum = tinhtong(n);
		printf("Tong = %d",sum);
	}
}

int tinhtong(int n)
{
	int s = 0, sodu;
	do
	{
		sodu = n % 10;
		n = n/10;
		s += sodu;
	}
	while (n > 0);
	return s;
}
