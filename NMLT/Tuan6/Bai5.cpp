#include <stdio.h>

main()
{
	int n,i,s;
	printf("Nhap so nguyen duong N: ");
	scanf("%d",&n);
	while (n < 0)
	{
		printf("Yeu cau nhap lai: ");
		scanf("%d",&n);
	}
	if (n == 0)
		i = 0;
	else if (n % 2 == 0)
		i = 2;
	else if (n % 2 != 0)
		{
		i = 1;
		}
	while (i <= n)
		{
		s *= i;
		i += 2;
		}
	printf("S = %d",s);
}
