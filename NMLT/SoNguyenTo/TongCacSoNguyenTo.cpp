#include <stdio.h>
#include <math.h>
int nguyenTo(int n)
{
	int value = sqrt(n),i;
	if (n == 1) return 0;
	for (i = 2; i <= value; i++)
	{
		if (n % i == 0)
		return 0;
	}
	return 1;
}

int tongNguyenTo(int n)
{
	int sum = 0, n_phai;
	while (n > 0) //tach so trong chuoi
	{
		n_phai = n % 10; n /= 10;
		if (nguyenTo(n_phai) == 1)
		{
			sum += n_phai;
		}
	}
	return sum;
}

int main()
{
	int n;
	printf("Nhap n: "); scanf("%d",&n);
	printf("%d",tongNguyenTo(n));
}

