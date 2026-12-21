#include <stdio.h>
main()
{
	int n,i;
	printf("Nhap so nguyen: ");
	scanf("%d",&n);
	printf("Cac uoc so cua %d: ",n);
	for (i = 1; i <= n; i++)
	{
		if (n%i == 0)
		printf("%d ",i);
		continue;
	}
}
